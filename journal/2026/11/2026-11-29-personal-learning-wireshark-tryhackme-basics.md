---
title: "WireShark: TryHackMe Basics"
date: 2026-11-29
source: personal-learning
source_name: "Personal learning"
start: "3:49 PM"
end: "5:06 PM"
duration_minutes: 77
tags: ["tools", "wireshark"]
confidence: 4
---

# WireShark: TryHackMe Basics

_Personal learning · self-study log_  
**Sunday, Nov 29, 2026** · 3:49 PM – 5:06 PM · 1h 17m · Confidence 4/5 (Comfortable)

Tags: `tools` `wireshark`

## Notes

### Tool Overview

Wireshark is a tool that helps analyze networks traffic. It helps detect network anomalies, failure points, congestion, and it overall help in investigate and learn protocol details.

### Packet Dissection

#### Packet Details

Each packet consists of 5-7 layers based on the OSI model wherein the seven distinct layers are; frame/packet, source[MAC], source[IP], protocol, protocol errors, application protocol, and application data.

### Packet Navigation

#### Packet Numbers

Wireshark calculates the number of packets and display each packet with a unique number which helps for analysis during big captures to keep track of crucial events.

#### Go To Packet

This tool allows for easy navigation within the pcapng file, this tool allows the user to be redirected to a specific packet based on the packet number.

#### Find Packet

This tool can be found in the "Edit --> Find Packet" menu that helps the user search inside the packets for a specific event of interest. This help analysts to find specific intrusion patterns that help them dig deeper during investigations.

This has 2 crucial points for finding packets which are [Input Type] and [Search Field]. For the first input type it accepts 4 types of input which are Display Filter, Hex, String, and Regex. String and regex are the most commonly used search types. The searches are case sensitive but case sensitivity can be edited using the radio button. As for the second input type, it accepts searches through 3 panes which are; Packet List, Packet Details, and Packet Bytes. It is important to know the available information in each pane to find the event of interest.

#### Mark Packets

Marking of packets is another helpful tool that allows an analyst to highlight specific packets for further investigation by marking it. Navigated through "Edit" or the "right-click" menu to mark/unmark packets. The marked packets are shown in black regardless of the original color representing the connection type. Note: each marked packet information is renewed every file session, so marked packets are lost after closing the capture file.

#### Packet Comments

This is another helpful tool for investigations that allows analysts to add comments for particular packets to help the further investigation and point out important/suspicious points for other layer analysts. Note: Unlike packet marking, the comments stay within the capture file until the operator removes them.

#### Export Packets

Captures contain thousand of packets in a single file, this export feature help separate specific packages from the file and dig deeper to resolve an incident. This functionality helps analysts share the only suspicious packages therefore redundant information is not included in the analysis process. We use "File" menu to export packets.

#### Export Objects

Wireshark can extract files transferred from the wire. Exporting objects are only for selected protocols; [DICOM, HTTP, IMF, SMB, and TFTP]/

#### Time Display Format

Wireshark lists the packet as they are captured, so investigating the default flow is not always the best option. By default, Wireshark uses "Seconds Since Beginning of Capture", using UTC Time Display Format helps provide a better view. Navigated through "View --> Time Display Format" menu.

#### Expert Info

Expert Info helps provide a group of categories in three different severities. In the order Chat - Note - Warn - Error, they are categorized by color with Blue - Cyan - Yellow - Red. It is navigated through the lower left bottom section in the status bar or through "Analyse --> Expert Information" menu to view all available information entries via a dialogue box.

### Packet Filtering

#### Packet Filtering

Wireshark makes use of two types of filtering approaches: capture and display filters. Capture filters are used for "capturing" only the packets valid for the used filter. While Display filters are used for "viewing" the packets valid for the used filter.

#### Apply as Filter

The most basic way of filtering traffic. By clicking on the field you want to filter and then using the "right-click menu" or "Analyse --> Apply as Filter" menu to filter the specific value.

#### Conversation Filter

When using the "Apply as a Filter" option, you filter a single entity of the packet. But this conversation filter is a good way for investigating particular packet values. For example, you want to investigate a specific packet number and all linked packets by focusing on IP addresses and port numbers. In that case, this filter will help you view the related packets and hide the other packets easily. Navigated through "right-click menu" or "Analyse --> Conversation Filter" menu.

#### Colourise Conversation

This option is similar to the "Conversation Filter" with one difference. It highlights the linked packets without applying a display filter decreasing the number of viewed packets. Navigate through "right-click menu" or "View --> Colourise Conversation" menu to colourise a linked packet conversation in a single click. Note: you can use "View --> Colourise Conversation --> Reset Colourisation" menu to undo this operation.

#### Prepare as Filter

This filter doesn't apply the filters after the choice, it adds the required query to the pane and waits for the execution command (enter) or another chosen filtering option by using the "and/or.." from the "right-click menu".

#### Apply as Column

Using "right-click menu" or "Analyse --> Apply as Column" menu to add columns to the packet list pane. Clicking on a value and applying it as a column will make it visible. to the packet list pane. This function helps analysts examine the appearance of a specific value/field across the available packets in the capture file. You can enable/disable the columns shown in the packet list pane by clicking on the top of the packet list pane.

#### Follow Stream

This allows the analyst to view traffic as it is presented at the application level. Following the protocol, streams helps analysts recreate the application-level data and understand the event of interest. Used through the "right-click menu" or "Analyse --> Follow TCP/UDP/HTTP Stream" menu to follow traffic streams.

#### Summary

I was able to utilize the capture and display filters which overall helped me answer the flag questions. Utilizing the follow http stream and find tool in order to determine the number of artist and artist name based on the HTTP Stream.

## Key takeaways

- I was able to learn about the key foundation in navigating WireShark, the usual tools like "Go to Packet", "Find Packet", and the filtering tools to use during investigation. Overall, it was a fun module and i learned a lot from it and I hope to learn deeper concepts on Wireshark Utilization.

## Resources

- TryHackMe Module; WireShark: The Basics

---

[← Back to the journal](../../../README.md)
