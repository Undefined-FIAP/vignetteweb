package br.com.vignette.repositories;

import br.com.vignette.models.Wine;
import java.math.BigDecimal;
import java.util.Arrays;
import java.util.List;

public class MockWineRepository implements WineRepository {
    @Override
    public List<Wine> findActive() {
        return Arrays.asList(
                new Wine(1L, "Château Luminaire", "Vinho encorpado com notas de carvalho",
                        "Cabernet Sauvignon", 2018, new BigDecimal("145.00"),
                        "img/figma/home-wine-1.png", "Tânico, Carvalho"),
                new Wine(2L, "Domaine de l'Aube", "Vinho branco fresco e cítrico",
                        "Chardonnay", 2021, new BigDecimal("95.00"),
                        "img/figma/home-wine-2.png", "Fresco, Cítrico"),
                new Wine(3L, "Reserva Nostalgia", "Vinho elegante com perfil frutado",
                        "Pinot Noir", 2019, new BigDecimal("180.00"),
                        "img/figma/home-wine-3.png", "Terroso, Frutado")
        );
    }
}
