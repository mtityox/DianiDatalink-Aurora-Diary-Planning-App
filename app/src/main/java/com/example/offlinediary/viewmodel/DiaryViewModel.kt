package com.example.offlinediary.viewmodel

import androidx.lifecycle.ViewModel
import androidx.lifecycle.ViewModelProvider
import androidx.lifecycle.viewModelScope
import androidx.lifecycle.viewmodel.CreationExtras
import com.example.offlinediary.data.DiaryEntry
import com.example.offlinediary.data.DiaryRepository
import com.example.offlinediary.data.Task
import kotlinx.coroutines.flow.MutableSharedFlow
import kotlinx.coroutines.flow.SharedFlow
import kotlinx.coroutines.flow.SharingStarted
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asSharedFlow
import kotlinx.coroutines.flow.catch
import kotlinx.coroutines.flow.map
import kotlinx.coroutines.flow.stateIn
import kotlinx.coroutines.launch

sealed interface DiaryUiState {
    data object Loading : DiaryUiState
    data class Success(val entries: List<DiaryEntry>) : DiaryUiState
    data class Error(val message: String) : DiaryUiState
}

sealed interface TaskUiState {
    data object Loading : TaskUiState
    data class Success(val tasks: List<Task>) : TaskUiState
    data class Error(val message: String) : TaskUiState
}

class DiaryViewModel(
    private val repository: DiaryRepository
) : ViewModel() {

    // Expose the UI State for Compose
    val uiState: StateFlow<DiaryUiState> = repository.allEntries
        .map { entries -> DiaryUiState.Success(entries) as DiaryUiState }
        .catch { e -> emit(DiaryUiState.Error(e.message ?: "Failed to load entries")) }
        .stateIn(
            scope = viewModelScope,
            started = SharingStarted.WhileSubscribed(5000),
            initialValue = DiaryUiState.Loading
        )

    val tasksUiState: StateFlow<TaskUiState> = repository.allTasks
        .map { tasks -> TaskUiState.Success(tasks) as TaskUiState }
        .catch { e -> emit(TaskUiState.Error(e.message ?: "Failed to load tasks")) }
        .stateIn(
            scope = viewModelScope,
            started = SharingStarted.WhileSubscribed(5000),
            initialValue = TaskUiState.Loading
        )

    // SharedFlow to emit one-time events like errors for Snackbar display
    private val _uiEvent = MutableSharedFlow<String>()
    val uiEvent: SharedFlow<String> = _uiEvent.asSharedFlow()

    fun addEntry(title: String, content: String, moodEmoji: String) {
        viewModelScope.launch {
            try {
                val newEntry = DiaryEntry(
                    title = title,
                    content = content,
                    timestamp = System.currentTimeMillis(),
                    moodEmoji = moodEmoji
                )
                repository.insertEntry(newEntry)
            } catch (e: Exception) {
                _uiEvent.emit("Error saving entry: ${e.localizedMessage}")
            }
        }
    }

    fun updateEntry(entry: DiaryEntry) {
        viewModelScope.launch {
            try {
                repository.updateEntry(entry.copy(timestamp = System.currentTimeMillis()))
            } catch (e: Exception) {
                _uiEvent.emit("Error updating entry: ${e.localizedMessage}")
            }
        }
    }

    fun deleteEntry(entry: DiaryEntry) {
        viewModelScope.launch {
            try {
                repository.deleteEntry(entry)
            } catch (e: Exception) {
                _uiEvent.emit("Error deleting entry: ${e.localizedMessage}")
            }
        }
    }

    fun addTask(title: String) {
        viewModelScope.launch {
            try {
                val newTask = Task(title = title, due_date = System.currentTimeMillis())
                repository.insertTask(newTask)
            } catch (e: Exception) {
                _uiEvent.emit("Error saving task: ${e.localizedMessage}")
            }
        }
    }

    fun updateTask(task: Task) {
        viewModelScope.launch {
            try {
                repository.updateTask(task)
            } catch (e: Exception) {
                _uiEvent.emit("Error updating task: ${e.localizedMessage}")
            }
        }
    }

    fun deleteTask(task: Task) {
        viewModelScope.launch {
            try {
                repository.deleteTask(task)
            } catch (e: Exception) {
                _uiEvent.emit("Error deleting task: ${e.localizedMessage}")
            }
        }
    }
}
