package br.com.vignette.repositories;

import br.com.vignette.models.Wine;
import java.util.List;

public interface WineRepository {
    List<Wine> findActive();
}
