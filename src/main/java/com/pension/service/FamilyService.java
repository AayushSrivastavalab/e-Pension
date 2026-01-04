package com.pension.service;

import com.pension.dto.FamilyDTO;
import com.pension.dto.FamilyDtoWrappper;
import com.pension.entity.Family;
import com.pension.entity.FamilyId;
import com.pension.repository.FamilyRepository;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.PersistenceUnit;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;


@Service
public class FamilyService {

    @PersistenceUnit
    private EntityManagerFactory emf;

    @Autowired
    FamilyRepository familyRepository;

    public void saveFamilyMembers(FamilyDtoWrappper familyDtoWrappper) {
        String sql = """
                INSERT INTO family_details (G_NAME, G_DOB, G_RELATION, G_LOCALITY, G_PIN, G_STATE, EMPLOYEE_ID)
                VALUES (:G_NAME, :G_DOB, :G_RELATION, :G_LOCALITY, :G_PIN, :G_STATE, :EMPLOYEE_ID)
                """;

        EntityManager em = null;

        try {
            System.out.println("famli list to string : "+  familyDtoWrappper.toString());


            for (FamilyDTO meFamily:familyDtoWrappper.getFamilyMembers() ) {
                System.out.println("meFamliy  : "+meFamily);

                Family family = new Family();
                FamilyId id = new FamilyId();
                id.setEmployeeId(meFamily.getEmployeeId());
                id.setGuardianName(meFamily.getGuardianName());
                family.setId(id);
                family.setGuardianDOB(meFamily.getGuardianDOB());
                family.setGuardianLocality(meFamily.getGuardianLocality());
                family.setGuardianPIN(meFamily.getGuardianPIN());
                family.setGuardianState(meFamily.getGuardianState());
                family.setGuardianRelation(meFamily.getGuardianRelation());
                familyRepository.save(family);
            }

            System.out.println("Inserted " + familyDtoWrappper.getFamilyMembers().size() + " family members.");
        } catch (Exception e) {
            if (em != null && em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            e.printStackTrace();
        } finally {
            if (em != null) em.close();
        }
    }
}
