package com.example.solulab.repository;

import com.example.solulab.entity.Platforms;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PlatformsRepository extends JpaRepository<Platforms,Integer> {

}
