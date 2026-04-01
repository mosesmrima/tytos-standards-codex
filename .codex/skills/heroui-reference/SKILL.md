---
name: heroui-reference
description: HeroUI v3 React component reference. Activate when building UI components, creating pages, or styling. Covers all 75+ components with import paths and code examples. Use this instead of building custom components.
---

# HeroUI v3 React Reference

> Full docs: https://www.heroui.com/docs/react/components

## Installation

```bash
bun add @heroui/styles @heroui/react
```

## CSS Setup (globals.css)

```css
@import "tailwindcss";
@import "@heroui/styles";
```

## All components import from `@heroui/react`

### Buttons
Button, ButtonGroup, CloseButton, ToggleButton, ToggleButtonGroup

### Forms
Input, TextField, TextArea, NumberField, SearchField, InputOTP, InputGroup, Select, ComboBox, Autocomplete, Checkbox, CheckboxGroup, RadioGroup, Switch, Slider, Form, Fieldset, Label, Description, FieldError

### Date/Time
Calendar, RangeCalendar, DateField, DatePicker, DateRangePicker, TimeField

### Data Display
Table (TableHeader, TableBody, TableColumn, TableRow, TableCell), Card (CardHeader, CardBody, CardFooter), Avatar, Badge, Chip, Kbd, ListBox, TagGroup

### Navigation
Tabs (Tab), Breadcrumbs, Link, Pagination, Accordion, Disclosure, DisclosureGroup

### Overlays
Modal (ModalContent, ModalHeader, ModalBody, ModalFooter), AlertDialog, Drawer, Popover, Tooltip, Dropdown (DropdownTrigger, DropdownMenu, DropdownItem), Toast

### Feedback
Alert, Spinner, Skeleton, ProgressBar, ProgressCircle, Meter

### Layout
Separator, Surface, Toolbar, ScrollShadow

## Common Patterns

### Button
```tsx
import { Button } from "@heroui/react"
<Button color="primary" variant="solid" onPress={handleClick}>Save</Button>
<Button color="danger" variant="flat" isLoading={loading}>Delete</Button>
```

### Modal
```tsx
import { Modal, ModalContent, ModalHeader, ModalBody, ModalFooter, Button, useDisclosure } from "@heroui/react"

const { isOpen, onOpen, onOpenChange } = useDisclosure()
<Button onPress={onOpen}>Open</Button>
<Modal isOpen={isOpen} onOpenChange={onOpenChange}>
  <ModalContent>
    {(onClose) => (
      <>
        <ModalHeader>Title</ModalHeader>
        <ModalBody>Content</ModalBody>
        <ModalFooter>
          <Button color="danger" variant="light" onPress={onClose}>Close</Button>
          <Button color="primary" onPress={onClose}>Action</Button>
        </ModalFooter>
      </>
    )}
  </ModalContent>
</Modal>
```

### Table
```tsx
import { Table, TableHeader, TableBody, TableColumn, TableRow, TableCell } from "@heroui/react"
<Table aria-label="Data">
  <TableHeader>
    <TableColumn>Name</TableColumn>
    <TableColumn>Email</TableColumn>
  </TableHeader>
  <TableBody>
    <TableRow key="1">
      <TableCell>John</TableCell>
      <TableCell>john@example.com</TableCell>
    </TableRow>
  </TableBody>
</Table>
```

### Form
```tsx
import { Form, TextField, Button } from "@heroui/react"
<Form onSubmit={handleSubmit}>
  <TextField label="Name" name="name" isRequired />
  <TextField label="Email" name="email" type="email" isRequired />
  <Button type="submit" color="primary">Submit</Button>
</Form>
```

### Select
```tsx
import { Select, SelectItem } from "@heroui/react"
<Select label="Role" placeholder="Select a role">
  <SelectItem key="admin">Admin</SelectItem>
  <SelectItem key="user">User</SelectItem>
</Select>
```

### Toast
```tsx
import { toast } from "@heroui/react"
toast.success("Saved!")
toast.error("Failed to save")
```

## Key Notes
- Use `onPress` not `onClick` (React Aria convention)
- Built on Tailwind CSS v4 — style with utility classes
- Compound components: Modal uses ModalContent/Header/Body/Footer
