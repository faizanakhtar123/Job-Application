package com.faizan.jobapp.repo;

import com.faizan.jobapp.model.JobPost;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.List;

@Repository
public class JobRepo {
    private  final List<JobPost> jobs = new ArrayList<>();
    public void addJob(JobPost jobPost){
        jobs.add(jobPost);
    }
    public List<JobPost> getAllJobs() {
        return jobs;
    }
    public JobPost getJobById(int postId){
        for(JobPost jobPost : jobs) {
            if(jobPost.getPostId() == postId) return jobPost;
        }
        return null;
    }
}
