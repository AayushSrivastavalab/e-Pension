package com.pension.service;

import com.pension.entity.Deduction;
import com.pension.entity.Family;
import com.pension.entity.FamilyId;
import com.pension.entity.UserInfo;
import com.pension.repository.DeductionRepo;
import com.pension.repository.FamilyRepository;
import com.pension.repository.UserDetailsRepo;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.PersistenceUnit;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class UserInfoService {

    @PersistenceUnit
    private EntityManagerFactory emf;

    @Autowired
    UserDetailsRepo userDetailsRepo;

    @Autowired
    DeductionRepo  deductionRepo;


    @Autowired
    FamilyRepository familyRepository;

    public int saveUserInfo(UserInfo info) {
        System.out.println("Data before saving : " + info.toString());
        userDetailsRepo.saveAndFlush(info);
        return 1;

    }

    public UserInfo getPersonalDetail(String empId){
     Optional<UserInfo> personalDetails=   userDetailsRepo.findById(empId);
     if (!personalDetails.isEmpty()){
         System.out.println("user personal details  : "+personalDetails);
         return personalDetails.get();
     }else{
         return null;
     }

    }
    public Deduction getDeducationDetail(String empId){
        Optional<Deduction> deductionDetails=   deductionRepo.findById(empId);
        if (!deductionDetails.isEmpty()){
            System.out.println("user personal details  : "+deductionDetails);
            return deductionDetails.get();
        }
        return null;
    }

    public   List<Family> getfamilyDetails(String empId) {
        List<Family> familyDetailsList = familyRepository.findByIdEmployeeId(empId);

        System.out.println("Family details  : "+familyDetailsList.toString());
        if(familyDetailsList.size()>0){
            return familyDetailsList;
        }else{
            return  null;
        }

    }

}