package br.com.vignette.services;

import br.com.vignette.models.Wine;
import br.com.vignette.repositories.WineRepository;
import br.com.vignette.repositories.JdbcWineRepository;
import br.com.vignette.repositories.MockWineRepository;
import br.com.vignette.config.AppConfig;

import java.util.List;

public class WineService {
    private final WineRepository repository;

    public WineService() {
        this(AppConfig.isAws() ? new JdbcWineRepository() : new MockWineRepository());
    }

    WineService(WineRepository repository) {
        this.repository = repository;
    }

    public List<Wine> listWines() {
        return repository.findActive();
    }
}
