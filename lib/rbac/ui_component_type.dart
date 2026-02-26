/// Represents distinct UI components or features within the application.
/// By tying widget visibility directly to these identifiers, the UI remains
/// completely decoupled from abstract roles. The UI only queries "Can the 
/// current user see [component]?", keeping presentation logic dumb and clean.
enum UIComponentType {
  revenueChart,
  userLogs,
  settings,
  profile,
  dailyTasks,
  helpCenter,
  billing,
  teamManagement,
  analytics,
  dashboard,
}
