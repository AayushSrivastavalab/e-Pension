package com.pension.repository;

import com.pension.entity.Family;
import com.pension.entity.FamilyId;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface FamilyRepository extends JpaRepository<Family, FamilyId> {

    List<Family> findByIdEmployeeId(String employeeId);
}

