package com.example.offlinediary.ui.theme

import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.darkColorScheme
import androidx.compose.runtime.Composable

private val DarkColorScheme = darkColorScheme(
    primary = DiaryPrimary,
    secondary = DiarySecondary,
    background = DiaryBackground,
    surface = DiarySurface,
    onPrimary = DiaryText,
    onSecondary = DiaryBackground,
    onBackground = DiaryText,
    onSurface = DiaryText,
    surfaceVariant = DiarySurface,
    onSurfaceVariant = DiaryTextSecondary
)

@Composable
fun OfflineDiaryTheme(
    darkTheme: Boolean = isSystemInDarkTheme(),
    content: @Composable () -> Unit
) {
    MaterialTheme(
        colorScheme = DarkColorScheme,
        content = content
    )
}
