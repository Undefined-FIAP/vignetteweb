package br.com.vignette.repositories;

import br.com.vignette.models.Wine;

import java.math.BigDecimal;
import java.util.Arrays;
import java.util.List;

/**
 * Local repository seam. Replace findActive with a parameterized JDBC query
 * against Amazon RDS when the database properties are supplied.
 */
public class WineRepository {
    public List<Wine> findActive() {
        return Arrays.asList(
                new Wine(1L, "Château Luminaire",
                        "Vinho encorpado com notas de carvalho",
                        "Cabernet Sauvignon", 2018, new BigDecimal("145.00"),
                        "https://images.unsplash.com/photo-1584916201218-f4242ceb4809?w=300&q=80",
                        "Tannic, Oak"),
                new Wine(2L, "Domaine de l'Aube",
                        "Vinho branco fresco e cítrico",
                        "Chardonnay", 2021, new BigDecimal("95.00"),
                        "https://images.unsplash.com/photo-1585553616435-2dc0a54e271d?w=300&q=80",
                        "Crisp, Citrus"),
                new Wine(3L, "Reserva Nostalgia",
                        "Vinho elegante com perfil frutado",
                        "Pinot Noir", 2019, new BigDecimal("180.00"),
                        "https://images.unsplash.com/photo-1569919659476-f0852f6834b7?w=300&q=80",
                        "Earthy, Fruity")
        );
    }
}
