Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485985;
	b=JE+L89V+x3x+mToOGT5zIUe+j7afP7J/tJe1Mwg6LwPVjwEjcZmK5hDhcqPhsM4cTnOt
	 dYFCR/9tr1e0pyi4WGWVYKJrnnr4cWFZZgTV7qqG8twjMPa2NmG4BTuWmaMJqrR11RFlt
	 zQnh+Gh1tOSxDfVVr0MmD8Zih8p8uyORce0rj1XYLD7TpD4ZAIYH9GtcP8Hspq3DyDh0w
	 GoVZn5ALAMTkMAZN+OdAslvAPB6bz8uFBRqcqBy9c3YLuvwuSiP19rrT7//5amqMKMb3b
	 TGhberbZMC9x3858MULBmfzSyazDnayXvfFbLUDCeXoqHInJ61qiSPgSCX1gnriZ9WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485985;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mC9VhkJNiCTGHsvaswJl5DrWS/0HR8RfP+j5ebAgM+I=;
	b=NAzZG00GSK7argAPibA22WtY+ANAB/PPo850aLjijc9JETLYi40kXfJB30f11OVt1EeH
	 TSqgOpz9Lh1m441eoLHTMtMecAmxa2kaHc/YSchAxbWVEbGpFCSpkgqjz0Esnq0XdFvQl
	 E9R7e7XOZWjDmV/HEk8MKfLmFu86/nimBG+tQIzcTttX7+lpeUJhnxjXERFjwcjsoitZz
	 VvRtBXbQnGGgKwP21BUlYBMWFov7yueJbxFulcGB6RhnL/iqLOeASS9ktCj19m5+s4uck
	 pocjYR/AfsCiw7VQ7AU8xw1G+LQ1/IanZ4zbkFqwKIXCcTt7Q842Jz1h/U8e+Y9qG9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hX6wahCa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E40606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hX6wahCa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC8141F000D9;
	Mon, 28 Dec 2026 19:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485985;
	bh=mC9VhkJNiCTGHsvaswJl5DrWS/0HR8RfP+j5ebAgM+I=;
	h=From:Subject:Date:To:Cc;
	b=hX6wahCayaMLy/wgs05LCSozl+0nqK2iUjQBVyt2vjDzgH6kz7wsljowd0ewM/qon
	 J18/bud7k4/wyijSkNmT6Ivk06q6b5Ghm+9d9MsYlaf6azD4E6qFP09pPNLwiaWWhr
	 CLj+1u9MA3umchBZ4fLF0ZolPlbyS7umTGydcoTshO4QRv6H/W28SYCuSB2yrMvYiF
	 qZFo3Abl0b2VuGRSEc6Z2IOPCJj4jsS2dCderwq7mR3kcbL/7d8u0LfcVCxLt/8fya
	 IpeHTwHv8APTpuYc18Iem90egSCO0RH00gxHY4Qpv1R8R7eGdODNsEBg2GFXMRTz/t
	 HWi3mVOFahrjA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-net v4 00/19] mptcp: misc fixes: extract 1
Date: Mon, 28 Dec 2026 20:25:42 +0100
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALe3MmsC/43PwQ6CMAwG4FcxOzuzlTHAk+9hPGyzwFQG2SbRG
 N7dgReNifH4p+3X9kECeouBbFcP4nG0wfYuBbFeEdMq1yC1x5QJMJAcAGg3RDNQ06nQO1rbGwa
 Kt+iViZxqUSoopNBS5yQJg8elIwF78hp0GMnhVQpXfUITZ31ubm2Ivb8vl4x8Gflr6cgpo7yUV
 Z1zkzOhd2f0Di+b3jfLqhHesew3BgmrQDB5rBlPr3xh2TuW/8ay+TJV6BpUKbTgH9g0TU9e0wK
 IfgEAAA==
X-Change-ID: 20261222-mptcp-cmason-fixes-extract1-b48a2764b6b5
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Tao Cui <cuitao@kylinos.cn>, Quanye Yang <quanyeyang@proton.me>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7768; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=VN5CIx7bNf3BXU4JjlreKMtTapIy1MF/KvqJgjduxBs=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtl9i+ro4wsFfxo1fuzap5hvzxog1tX8O8i+ets1b6
 t2aVL1pHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABMJPc7IMG1C4WUBKa/oA73z
 vl1kSO63fvj89vaPz+T4bs7SZ93+Jorhn+GcKfO5aqztmzS+nDdROWC164KamEn9CrdlNmuNFM/
 fYwYA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Here are some fixes extracted from the "mptcp: misc fixes" series which
got too big: I would like to send these patches to netdev next, so
adding them here for a first review.

- Patches 1-4: when a listener is closed, or gets another congestion
  control, while clients are connecting to it, do not release its
  subflow context twice, and do not use a pointer to its ULP or CC ops
  modified during its copy. And once it is shut down, do not let it get
  the espintcp ULP during such a copy. The kernel could crash in all
  these cases. Fixes for v5.7, and v5.6.

- Patch 5: after a simultaneous connect, reset the MP_JOIN subflows,
  which could trigger a warning, or make the connection fall back to
  TCP. A fix for v5.7.

- Patch 6: with MSG_PEEK, do not skip data after a partly peeked skb:
  the peeked data was corrupted. A fix for v6.18.

- Patches 7-11: about the passive MP_JOIN subflows established while the
  MPTCP socket is owned by the user: do not fall back, or trigger a
  warning, because of the data received on them, do not modify their
  first mapping, do not leak them if the MPTCP socket is closed or
  disconnected at that time, close them if they have been closed in the
  meantime, and detach them from the socket when they are refused. Fixes
  for v6.4, v5.17, and v6.19.

- Patch 12: when received data goes past its mapping, do not pass it to
  the MPTCP socket before a reset, or the part that is not mapped could
  be read at the wrong place. A fix for v6.12.

- Patch 13: with the userspace PM, and SYN cookies, keep refusing the
  MP_JOIN SYNs when no daemon is running, also after having failed to
  create a subflow. A fix for v6.4.

- Patches 14-16: cap the number of extra subflows with the userspace PM,
  not to wrap this counter, and tolerate its reset on disconnect: a
  warning could be triggered when decrementing it. Fixes for v7.3.

- Patch 17: on disconnect, reset the ID of the endpoint linked to the
  initial subflow: when the socket was reused, another endpoint could be
  taken for this one, and the initial subflow closed when removing it. A
  fix for v6.0.

- Patches 18-19: when a 'laminar' endpoint is used again, do not count
  it several times if it is also a 'subflow' one, which could trigger a
  warning when removing it, and use the ID 0 if it is linked to the
  initial subflow. Fixes for v6.18.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes since v4 of "mptcp: misc fixes", also in the patches:
- Patches 1-2: new, for crashes observed when closing listeners, while
  testing another patch.
- Patches 5-6: patches 1 and 4 from v4, with the same code: only notes
  added under the "---", for comments from Clashiko and Sashiko.
- Patches 7-8: new, for issues found by review agents.
- Patch 9: new, Tao Cui's patch, extended to the close() case found by a
  review agent.
- Patch 10: new, for an issue found by a review agent.
- Patch 11: new, for an issue spotted by Sashiko.
- Patch 12: new, for an issue spotted by Clashiko.
- Patches 14-16: new, from Tao Cui and Quanye Yang, with how the issues
  have been found, patch 15 adapted to patch 9, and still decrementing
  the counter once disconnected (review agent), and patch 16 with the
  same Fixes tag as patch 14 (review agent).
- Link to v4: https://patch.msgid.link/20261127-mptcp-cmason-fixes-v4-0-3f393ea8c48d@kernel.org

---
Changes in v4:
- Patch 4: commit message: explicit note for the backports. (Clashiko,
  Sashiko)
- Patch 5: commit message: extended note for the backports. (Clashiko)
- Patch 12: commit message: mention the case that is not checked.
  (Clashiko)
- Patch 15: use the same helper with the userspace PM. (Sashiko)
- Patch 19: simpler: when mpc_endpoint_id is not set yet, this is fixed
  by a patch for mptcp-next instead, for all the types of endpoints.
- Patches 1, 3, 10, 13 and 17: only notes added under the "---".
- Link to v3: https://patch.msgid.link/20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org

Changes in v3:
- Patch 2: commit message: mention the other race. (Clashiko)
- Patch 3: new, for an issue spotted by Clashiko.
- Patch 5: set the reset reason, and count the subflows closed before
  being established. (Clashiko)
- Patch 12: commit message: map_seq in the note for the backports.
  (Clashiko)
- Patch 13: new, for an issue spotted by Clashiko and Sashiko.
- Patch 17: new, for an issue spotted by Clashiko.
- Patch 19: set mpc_endpoint_id if it was not set yet. (Clashiko)
- Patches 1, 10, 15-16 and 18: only notes added under the "---".
- Link to v2: https://patch.msgid.link/20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org

Changes in v2:
- Patch 1: do not modify the context of an IPv6 listener with an IPv4
  client. (Clashiko, Sashiko)
- Patch 2: do not read the pointer again if it was not set, and other
  commit in the note for the backports. (Clashiko)
- Patch 3: new, for an issue spotted by Clashiko.
- Patch 4: also reset the subflows closed before being established.
  (Clashiko, Sashiko)
- Patch 10: use RCU_INIT_POINTER(), and clearer comment. (Clashiko,
  Sashiko)
- Patch 11: commit message: the mapped part is dropped too. (Clashiko)
- Patch 12: lower the limit by one, not to wrap mptcpi_subflows_total.
  (Clashiko, Sashiko)
- Patch 13: take the msk lock before the accounting via Netlink.
  (Clashiko, Sashiko)
- Patch 14: check the limit before adding the local address, not to
  remove a known one. (Clashiko, Sashiko)
- Patches 15-16: new, for issues found by Sashiko when scanning the
  MPTCP code.
- Patches 6, 8, 9: only notes added under the "---".
- Link to v1: https://patch.msgid.link/20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org

---
Matthieu Baerts (NGI0) (15):
      mptcp: don't release the listener's context twice
      tcp: ulp: fix torn ops when cloning a listener
      tcp: ulp: deny espintcp on a former listener
      tcp: fix torn CC ops when cloning a listener
      mptcp: reset MP_JOIN subflows on simult connect
      mptcp: fix MSG_PEEK after a partly peeked skb
      mptcp: forbid fallback when queuing an MP_JOIN
      mptcp: keep mapping when flushing the join list
      mptcp: close subflows closed while in the join list
      mptcp: detach refused MP_JOIN subflows from the socket
      mptcp: don't pass unmapped data before a reset
      mptcp: pm: userspace: don't set accept_subflow
      mptcp: pm: reset MPC endpoint ID on disconnect
      mptcp: pm: kernel: laminar: count used endp once
      mptcp: pm: kernel: laminar: set ID 0 if needed

Quanye Yang (1):
      mptcp: pm: userspace: cap extra_subflows on Netlink subflow creation

Tao Cui (3):
      mptcp: close the subflows from the join list
      mptcp: pm: bound extra_subflows admission on userspace PM
      mptcp: pm: tolerate extra_subflows reset on disconnect

 net/ipv4/inet_connection_sock.c |  6 ++++
 net/ipv4/tcp_ulp.c              |  7 ++--
 net/mptcp/options.c             |  9 +++++
 net/mptcp/pm.c                  | 15 ++++----
 net/mptcp/pm_kernel.c           | 12 ++++---
 net/mptcp/pm_userspace.c        | 25 ++++++++-----
 net/mptcp/protocol.c            | 79 +++++++++++++++++++++++++++++++----------
 net/mptcp/protocol.h            | 14 ++++++--
 net/mptcp/subflow.c             | 25 ++++++++++++-
 9 files changed, 147 insertions(+), 45 deletions(-)
---
base-commit: 1edf99fef247efe4253b43252a37d28598d61031
base-tree: https://github.com/multipath-tcp/mptcp_net-next.git t/upstream
change-id: 20261222-mptcp-cmason-fixes-extract1-b48a2764b6b5

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

