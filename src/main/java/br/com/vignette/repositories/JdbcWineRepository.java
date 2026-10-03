package br.com.vignette.repositories;

import br.com.vignette.config.AppConfig;
import br.com.vignette.models.Wine;
import software.amazon.awssdk.auth.credentials.DefaultCredentialsProvider;
import software.amazon.awssdk.core.exception.SdkClientException;
import software.amazon.awssdk.regions.Region;
import software.amazon.awssdk.services.s3.model.GetObjectRequest;
import software.amazon.awssdk.services.s3.presigner.S3Presigner;
import software.amazon.awssdk.services.s3.presigner.model.GetObjectPresignRequest;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import java.util.Properties;

public class JdbcWineRepository implements WineRepository {
    private static final String SQL = "SELECT id, name, description, grape, vintage, price, image_key, tags "
            + "FROM wines WHERE active = true ORDER BY id";

    @Override
    public List<Wine> findActive() {
        String host = AppConfig.required("DB_HOST");
        String port = AppConfig.required("DB_PORT");
        String database = AppConfig.required("DB_NAME");
        if (!port.matches("[0-9]{1,5}") || !database.matches("[a-zA-Z0-9_]+")) {
            throw new IllegalStateException("DB_PORT ou DB_NAME inválido.");
        }
        String url = "jdbc:postgresql://" + host + ":" + port + "/" + database;
        Properties properties = new Properties();
        properties.setProperty("user", AppConfig.required("DB_USER"));
        properties.setProperty("password", AppConfig.required("DB_PASSWORD"));
        properties.setProperty("sslmode", "require");
        properties.setProperty("connectTimeout", "10");
        properties.setProperty("socketTimeout", "15");
        String cert = AppConfig.optional("DB_SSL_ROOT_CERT");
        if (!cert.isEmpty()) {
            properties.setProperty("sslmode", "verify-full");
            properties.setProperty("sslrootcert", cert);
        }
        List<Wine> wines = new ArrayList<Wine>();
        try (Connection connection = DriverManager.getConnection(url, properties);
             PreparedStatement statement = connection.prepareStatement(SQL);
             ResultSet rows = statement.executeQuery()) {
            while (rows.next()) {
                String imageKey = rows.getString("image_key");
                wines.add(new Wine(rows.getLong("id"), rows.getString("name"),
                        rows.getString("description"), rows.getString("grape"),
                        rows.getInt("vintage"), rows.getBigDecimal("price"),
                        imageUrl(imageKey), rows.getString("tags")));
            }
        } catch (SQLException exception) {
            throw new IllegalStateException("Não foi possível consultar a tabela wines no RDS.", exception);
        }
        return wines;
    }

    private String imageUrl(String key) {
        if (key == null || key.trim().isEmpty()) return "";
        String bucket = AppConfig.required("S3_BUCKET");
        try (S3Presigner signer = S3Presigner.builder()
                .region(Region.of(AppConfig.required("AWS_REGION")))
                .credentialsProvider(DefaultCredentialsProvider.create()).build()) {
            GetObjectRequest get = GetObjectRequest.builder().bucket(bucket).key(key).build();
            return signer.presignGetObject(GetObjectPresignRequest.builder()
                    .signatureDuration(Duration.ofMinutes(15)).getObjectRequest(get).build())
                    .url().toExternalForm();
        } catch (SdkClientException exception) {
            throw new IllegalStateException("Não foi possível carregar a imagem do S3. Confira AWS_PROFILE e s3:GetObject.", exception);
        }
    }
}
