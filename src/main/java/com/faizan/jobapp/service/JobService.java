package com.faizan.jobapp.service;

import com.faizan.jobapp.model.JobPost;
import com.faizan.jobapp.repo.JobRepo;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class JobService {
    private final JobRepo jobRepo;
    public JobService(JobRepo jobRepo){
        this.jobRepo = jobRepo;
    }
    public void addJob(JobPost jobPost){
        if(jobPost.getPostProfile()==null || jobPost.getPostProfile().isBlank()){
            throw new IllegalArgumentException("Job profile cannot be empty");
        }
        if (jobPost.getReqExperience() < 0)
            throw new IllegalArgumentException("Experience cannot be negative");
        jobRepo.addJob(jobPost);
    }
    public List<JobPost> getAllJobs(){
        return jobRepo.getAllJobs();
    }
    public JobPost getJobById(int postId) {
        return jobRepo.getJobById(postId);
    }
}
