# untitled3

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


PART C1
1. Why can’t StatelessWidget use setState()?
= The reason why StatelessWidget cannot be used by setState is because statelessWidget has an immutable nature while setState has a mutable nature where data that has changed can be saved.
2. What happens if setState() is removed from the button?
= If setState() is deleted, the data will change but the appearance will not change and will remain the same.
3. Why is KrsDetailScreen better as StatelessWidget?
= Because KrsDetailScreen only displays where the data does not change and StatelessWidget is sufficient to use.
4. What kind of data should NOT be stored as state?
= Data that cannot affect changes to the UI.

PART C2
    setState()) {
        selectedCredits = selectedCredits + “3”;
        });

Identify the error: An error occurs because “3” in the code is a String not an int, it should be an int 3

Fix the code:
    setState()) {
    selectedCredits = selectedCredits + 3;
    });
Explain why the error occurred: because the data type must be integer because it cannot operate on strings and integers.

PART C3
1. Why validation is needed?
= Because validation will ensure that the KRS data matches the existing one to prevent negative amounts.
2. How state protects UI consistency?
= State maintains the UI in a way that the UI will display new data where the data has been validated and prevent incorrect displays.

Reflection
1. What confused me this week
= I still have trouble using setState() correctly, as when I select the elective course, there is no change in its appearance.
2. How state changed UI behavior
= Data stored in state and there is a change setState() will be called to rebuild the UI.
3. Errors I faced and solutions
= The problem I faced when creating this code was when I wanted to save course data where when I selected another course the previous course would be lost and not saved. The solution was when I created the course data I used a list where to store several courses at once. In addition, the problem that occurred when the course had been selected the course did not appear the changes were not displayed so I used setState() to be able to display the changed courses.
4. Differences between Stateful and Stateless
= Stateful data can change and when the data changes the UI can also be rebuilt using setState() while stateless data cannot be changed because it is immutable and the appearance will not change.

