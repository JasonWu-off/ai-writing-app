package com.aiwriting.app

import org.junit.Assert.assertEquals
import org.junit.Test

class AppInfoTest {
    @Test
    fun appTitleIsStable() {
        assertEquals("AI 写作", AppInfo.appTitle)
    }
}
