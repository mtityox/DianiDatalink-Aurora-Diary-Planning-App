package com.example.offlinediary.ui.screens

import androidx.compose.runtime.Composable
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import com.example.offlinediary.viewmodel.DiaryViewModel

@Composable
fun AppNavigation(viewModel: DiaryViewModel) {
    val navController = rememberNavController()

    NavHost(
        navController = navController,
        startDestination = "home"
    ) {
        composable("home") {
            HomeScreen(
                viewModel = viewModel,
                onAddClick = { navController.navigate("add_entry") },
                onTasksClick = { navController.navigate("tasks") },
                onEntryClick = { entry -> 
                    // Future: Route to edit, for now do nothing or route to add_entry and pass ID
                }
            )
        }
        composable("add_entry") {
            AddEditEntryScreen(
                viewModel = viewModel,
                onNavigateBack = { navController.popBackStack() }
            )
        }
        composable("tasks") {
            TasksScreen(
                viewModel = viewModel,
                onNavigateBack = { navController.popBackStack() }
            )
        }
    }
}
