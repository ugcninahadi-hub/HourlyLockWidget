import React from 'react';
import {SafeAreaView, StatusBar, StyleSheet, Text, View} from 'react-native';

function App(): React.JSX.Element {
  return (
    <SafeAreaView style={styles.safeArea}>
      <StatusBar barStyle="dark-content" />
      <View style={styles.container}>
        <Text style={styles.title}>Hourly Lock Widget</Text>
        <Text style={styles.body}>
          Add the lock screen widget from the iOS widget gallery. It shows{' '}
          <Text style={styles.code}>abcd</Text> on even hours and{' '}
          <Text style={styles.code}>1234</Text> on odd hours, updating at the
          top of each hour.
        </Text>
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  safeArea: {
    flex: 1,
    backgroundColor: '#f5f5f5',
  },
  container: {
    flex: 1,
    justifyContent: 'center',
    paddingHorizontal: 24,
  },
  title: {
    fontSize: 28,
    fontWeight: '700',
    marginBottom: 16,
    color: '#111',
  },
  body: {
    fontSize: 17,
    lineHeight: 26,
    color: '#333',
  },
  code: {
    fontFamily: 'Menlo',
    fontWeight: '700',
    color: '#111',
  },
});

export default App;
