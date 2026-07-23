package com.example.offlinediary.data

import kotlinx.coroutines.flow.Flow

class DiaryRepository(
    private val diaryDao: DiaryDao,
    private val taskDao: TaskDao
) {

    val allEntries: Flow<List<DiaryEntry>> = diaryDao.getAllEntries()
    val allTasks: Flow<List<Task>> = taskDao.getAllTasks()

    suspend fun getEntryById(id: Long): DiaryEntry? {
        return diaryDao.getEntryById(id)
    }

    suspend fun insertEntry(entry: DiaryEntry): Long {
        return diaryDao.insertEntry(entry)
    }

    suspend fun updateEntry(entry: DiaryEntry) {
        diaryDao.updateEntry(entry)
    }

    suspend fun deleteEntry(entry: DiaryEntry) {
        diaryDao.deleteEntry(entry)
    }

    suspend fun insertTask(task: Task): Long {
        return taskDao.insertTask(task)
    }

    suspend fun updateTask(task: Task) {
        taskDao.updateTask(task)
    }

    suspend fun deleteTask(task: Task) {
        taskDao.deleteTask(task)
    }
}
