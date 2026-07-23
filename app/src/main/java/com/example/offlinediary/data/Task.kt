package com.example.offlinediary.data

import androidx.room.Entity
import androidx.room.PrimaryKey

@Entity(tableName = "tasks")
data class Task(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val title: String,
    val due_date: Long? = null,
    val is_completed: Boolean = false,
    val category_id: Long? = null
)
