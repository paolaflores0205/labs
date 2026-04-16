package com.example.solulab.repository;


import com.example.solulab.entity.Distributors;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface DistributorsRepository extends JpaRepository<Distributors, Integer> {

}
