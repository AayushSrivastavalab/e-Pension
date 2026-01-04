package com.pension.repository;

import com.pension.entity.Deduction;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface DeductionRepo extends JpaRepository<Deduction, String> {
}
