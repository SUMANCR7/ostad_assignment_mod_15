# assignment_module_15

An elegant, responsive, and dynamic Profile UI built with Flutter. This project showcases structured layout design using Columns, Rows, Cards, and advanced interactivity like SnackBar and AlertDialog, managed dynamically using `StatefulWidget`.

---

## 🚀 Features Implemented
- **Structured Profile Card:** Showcases user image using `CircleAvatar`, name, profession, and short bio.
- **Interactive Buttons:** - **Follow Button:** Dynamically changes state to "Following" upon click and triggers a `SnackBar`.
- **Message Button:** Pops up a custom `AlertDialog` containing user contact details.
- **Interests Section:** Custom designed grid/row layout utilizing `Card`, `ClipRRect` for smooth rounded images, and organized action buttons.
- **State Management:** Converted successfully from `StatelessWidget` to `StatefulWidget` to maintain interactive UI states.

## 📸 Project Evolution & Screenshots (Step-by-Step)

Here is the visual journey of building this interactive Flutter application:

### Step 1: Initial Layout & Core Profile Card
*Starting with the basic structural setup of the profile layout.*

![img.png](img.png)

### Step 2: Contact Info & Action Buttons Added
*Integrating the email, phone icons along with follow and message actions.*
![img_1.png](img_1.png)

### Step 3: Expanding with Interests (Travel Card)
*Adding the first customized category card with a clean rounded top image and view actions.*
![img_2.png](img_2.png)

### Step 4: Final Core Layout (Travel & Photography)
*Achieving the parallel grid structure for multiple interest modules.*
![img_3.png](img_3.png)

### Step 5: Add a SnackBar
*Add a snackbar notification bar in follow button*
![img_4.png](img_4.png)

### Step 6: Interactive AlertDialog Popup
*Triggering the dynamic custom AlertDialog when the 'Message' action button is tapped.*
![img_5.png](img_5.png)