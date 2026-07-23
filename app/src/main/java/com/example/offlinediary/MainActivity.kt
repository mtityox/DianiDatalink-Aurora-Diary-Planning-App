package com.example.offlinediary

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.viewModels
import androidx.lifecycle.ViewModel
import androidx.lifecycle.ViewModelProvider
import androidx.room.Room
import com.example.offlinediary.data.AppDatabase
import com.example.offlinediary.data.DiaryRepository
import com.example.offlinediary.ui.screens.AppNavigation
import com.example.offlinediary.viewmodel.DiaryViewModel
import android.Manifest
import android.content.pm.PackageManager
import android.os.Build
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import androidx.work.ExistingPeriodicWorkPolicy
import androidx.work.PeriodicWorkRequestBuilder
import androidx.work.WorkManager
import com.example.offlinediary.worker.NotificationWorker
import java.util.Calendar
import java.util.concurrent.TimeUnit

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // 1. Initialize the Room Database
        val database = Room.databaseBuilder(
            applicationContext,
            AppDatabase::class.java, "diary.db"
        ).build()
        
        // 2. Initialize the Repository
        val repository = DiaryRepository(database.diaryDao(), database.taskDao())
        
        // 3. Create the ViewModel using a custom Factory to inject the repository
        val diaryViewModel by viewModels<DiaryViewModel> {
            object : ViewModelProvider.Factory {
                @Suppress("UNCHECKED_CAST")
                override fun <T : ViewModel> create(modelClass: Class<T>): T {
                    return DiaryViewModel(repository) as T
                }
            }
        }

        // Schedule Daily Notification
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            if (ContextCompat.checkSelfPermission(this, Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED) {
                ActivityCompat.requestPermissions(this, arrayOf(Manifest.permission.POST_NOTIFICATIONS), 101)
            }
        }
        scheduleNotification()

        // 4. Set the Compose UI Content
        setContent {
            // If you have a custom theme wrapper (e.g., OfflineDiaryTheme), wrap AppNavigation with it.
            // Otherwise, just call AppNavigation directly.
            AppNavigation(viewModel = diaryViewModel)
        }
    }

    private fun scheduleNotification() {
        val currentDate = Calendar.getInstance()
        val dueDate = Calendar.getInstance()

        dueDate.set(Calendar.HOUR_OF_DAY, 20)
        dueDate.set(Calendar.MINUTE, 0)
        dueDate.set(Calendar.SECOND, 0)
        dueDate.set(Calendar.MILLISECOND, 0)

        if (dueDate.before(currentDate)) {
            dueDate.add(Calendar.HOUR_OF_DAY, 24)
        }
        val timeDiff = dueDate.timeInMillis - currentDate.timeInMillis
        val dailyWorkRequest = PeriodicWorkRequestBuilder<NotificationWorker>(24, TimeUnit.HOURS)
            .setInitialDelay(timeDiff, TimeUnit.MILLISECONDS)
            .build()
            
        WorkManager.getInstance(applicationContext).enqueueUniquePeriodicWork(
            "DiaryReminder", 
            ExistingPeriodicWorkPolicy.UPDATE, 
            dailyWorkRequest
        )
    }
}