package br.com.vignette.services;

import br.com.vignette.models.Wine;
import br.com.vignette.repositories.WineRepository;

import java.util.List;

public class WineService {
    private final WineRepository repository;

    public WineService() {
        this(new WineRepository());
    }

    WineService(WineRepository repository) {
        this.repository = repository;
    }

    public List<Wine> listWines() {
        return repository.findActive();
    }
}
