Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201485;
	b=Xje7xfSm7PHwlPnou+53NZ5X5EqFP5q5iXL90bou6HxuQhVXFZlTH44H0PXSV1ndFAu0
	 SDeyZ6D0LJeGoQXuW1+GD1G1KQAMqDUwoQXBlr5EfHGdONk14Ycz59Izn6OAZYFttUCXQ
	 WgH9Yo7vnVx9ISWrhtHC0bXigWaCL+90deaPPcYc7QbgLLEAHj933hwohszCLGX72TUNE
	 RrQ1RBNl75AsLJLRtQbQGZMp51UekhQgqNHEUUoPAs55MCCFpsfJXTrNsljZB+uoyDyNL
	 W9KfU67OcVNPJBfIWU3qZNGmtqxe7Zxs7UxjtnMQkrTUSLs4qCeEZuhmdRaQmNG6rQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201485;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NpxMBkFuPI/NwgJPTeSBatiiU89MRRuJqodcxAuT9cQ=;
	b=j7zYFOFkE+q2Te1b5Gvj00MswSfwUFEcT4rls6E2sI4MigGpIlpuAQlJz2+ulqT+M+jC
	 a4ws/h1TFf8DgaxtmLIo0Lv004yJU72GKYdXBbqgDDiGP60AoGHhiM+CvVrM7oQtbm+0L
	 ku12bEWLPc8exGKag1B0zWfflO0s3XU9BD53rrNAliCCqz8k4rsVHPOEZQcrBCVlbDJFP
	 VW2iG+6H1fv6GTBEs+NhiisZIMAJhowZY4ItL3hpZlBNCLJX3CMOxjGg/e/ShPKUT8t2K
	 paLoRKSLJBUg35+xvacv65bF5VByZ6Ex7jddWlIW0ibOClVQegH+GHb375/xCKKb2aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXTLvmLF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9608D606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXTLvmLF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A11D41F000DA;
	Fri, 25 Dec 2026 12:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201485;
	bh=NpxMBkFuPI/NwgJPTeSBatiiU89MRRuJqodcxAuT9cQ=;
	h=From:Subject:Date:To:Cc;
	b=aXTLvmLF5FT6ON+4iBuMNdGm+CJGfQulpI02lSpbdvmys2NpYaUUqh2/gqHi8O9Hf
	 sQWaL74D8kT1VpgrDtw5pN6tCXdh0Y8QWkcYqIn631iC+lvAl26urTgtd2AYXRQMtp
	 lfE+/rgnxJdnHIEIlM6yALxBKrymwwoIf0qNk+GVifVFbCDxjYg3vzHM5tWmIsr8d8
	 aSNAKxyT6dpJDUyBXR8qwHvcAoPBTNPIyRCt5m3XrEaYCca2rwndJfXQPfs72+UFZc
	 gjkKcM++kEXEq8pDYSyAyFv4CR9L+dFW/rXC8EtvP8UfpfmVueXwHDuwazkShbff7q
	 fDYK0enDQar8w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-net v3 00/19] mptcp: misc fixes: extract 1
Date: Fri, 25 Dec 2026 13:22:04 +0100
Message-Id: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAPNfLmsC/42PwQ6CMBBEf8X0bE27QAVP/ofxQMsCVWlJWwmG8
 O8WuOjFeJzszJudiXh0Gj057SbicNBeWxNFst8R1ZamQaqrqAkwEBwAaNcH1VPVld4aWusRPcU
 xuFIFTmWal3AUqRQyI5HQO1wdEXAhW9BgINft5J/yhios9MXcah+se62fDHyN/FU6cMooz0VRZ
 1xlLJXnOzqDj4N1zVo1wCcs+Q2DCCsgZaKqGY9TvmDzPL8B+z2NGzEBAAA=
X-Change-ID: 20261222-mptcp-cmason-fixes-extract1-b48a2764b6b5
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Tao Cui <cuitao@kylinos.cn>, Quanye Yang <quanyeyang@proton.me>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7137; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=82r03EWI8QQyOZcfPbe5132nyllEHl7pBf2sLcVg5iM=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLL1EirtFM++Mbqs7aW63GPLrZv3Gqp/cBx8uJFfYM3Tr
 g3fzi736ihlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZjIgS8Mv9m8NOQvHru450yh
 +owXu42YqvyPe/Ra2XXufNpowV2SWs/IMOF07vZ1Gvkn1D4Z7Z4T52bbeNqbN+D52SmXOf8LTK9
 i5QUA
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
 net/mptcp/pm.c                  | 12 +++++--
 net/mptcp/pm_kernel.c           | 24 ++++++++++---
 net/mptcp/pm_userspace.c        | 25 ++++++++-----
 net/mptcp/protocol.c            | 79 +++++++++++++++++++++++++++++++----------
 net/mptcp/protocol.h            | 14 ++++++--
 net/mptcp/subflow.c             | 25 ++++++++++++-
 9 files changed, 161 insertions(+), 40 deletions(-)
---
base-commit: 1edf99fef247efe4253b43252a37d28598d61031
base-tree: https://github.com/multipath-tcp/mptcp_net-next.git t/upstream
change-id: 20261222-mptcp-cmason-fixes-extract1-b48a2764b6b5

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

