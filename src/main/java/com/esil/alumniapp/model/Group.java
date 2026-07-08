package com.esil.alumniapp.model;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name="groups")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Group extends BaseEntity {

    @Column(nullable=false)
    private String name;

    @Column(length=1000)
    private String description;
}