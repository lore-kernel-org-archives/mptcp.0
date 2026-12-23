Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044067;
	b=rDUBxfb60NJrqqFhod/glqGVrx+MBxHxIBi0rjMJQ6sAW4jV2thV8OzcgGChSu7GJfmC
	 Nq94ntu+UkmCINQz12JgJ6i3yX2J+k+BI5H2mShK3EwDc0gQ+Oi5uC9Z5Tx0pXztgOfm0
	 y+bFBgAk2XkuOK/gz0HlVoKGt7hmvBx6rNlZZFeWT9KbEhUci/fH6sg8BX0q9+7xM6hYb
	 LUn0xxdsiWt8BReSquIchZvlbcilVLrOlWjBCaSKcEa+tX2T9F2aPfH6zjrd08E/U71FW
	 +B0CA1TGZja0/7BVkXECORH+CwmeR9HQ1Y8wTfld6zw7pgL2k++989QEOA+ZTBbYTXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044067;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IvQoHlWVFj4DO1fmqZKDAs5C2LtnyaL6fuK/MtTkz18=;
	b=HkaBZrqJ487+9XWcwjijU0Nlj+0SYXkJ26DTdkOJ9pGd9q46i71Z1IB9W18C5k3kUtkX
	 QNhSyBFC8YDULUpSQS0Olmd1vX3mOHY4kF7TwJixTKJdGHoTrfo3mjDiOeWocehvs4671
	 9goiUgETHgkE9HA4Pxd0Do31JN52rEo2u4D82ELx5nAhGUucXfeX8GaBgMnmsTyUnh6K2
	 nmq4ECe8oDJ05btC1o3z8Aa1aqVXw2HCTK7d/RWaoNPjijiqnDpnIAlXA8QzEXLgUrXZM
	 7KIrbwoePWpi9Ydwe6ydT7INRxicHpJlu+JbdxPa4DbidD9pgXTglDVTkYBTmBOBOOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A75x2HXu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD928606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A75x2HXu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6C2E1F000DA;
	Wed, 23 Dec 2026 16:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044067;
	bh=IvQoHlWVFj4DO1fmqZKDAs5C2LtnyaL6fuK/MtTkz18=;
	h=From:Subject:Date:To:Cc;
	b=A75x2HXuNFxlOwgQDBedzq37fATvG0oAtSv3TP81uLm+6t2aZ7U6xQdL5P7b/3osj
	 T7n334tE7ToxV/hFwnsOGp8ISH83rqeywclc5Ifdw51uEKAEgmRhGOoD5q7W8mSup5
	 G5edJGVf2ICI0Gzp5uHL+iJT9Ok6ZCoY3YdzBdXNMnq3mZK73TJG40GbC8NicN9Pxl
	 irwAzDmiwoJo18yEXSyuiO2IzXdfVM3uJm+heiGRjyfUtdEJsSVwMY+E8djacfXKi8
	 3xR6mVCkcA4bUNO7cwbOd9P1ZRjZfvjYuFjrmK6YjNeNXbUa57TI3Y0zhI27qYkAC9
	 UMPb1a5vpT57g==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-net v2 00/16] mptcp: misc fixes: extract 1
Date: Wed, 23 Dec 2026 17:40:23 +0100
Message-Id: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAH75K2sC/42OQQ6CMBREr0L+2m9oAxVdcQ/Doq0fqEpL2kowh
 Ltb4AIuJzPzZhYI5A0FuGULeJpMMM4mwU8Z6F7ajtA8kgaec8E45ziMUY+oBxmcxdbMFJDm6KW
 ODFVRSX4RhRKqhEQYPe2JBLjDUbQUoTms8FFP0nGjb+HehOj8d38ysb3y1+jEMEdWiWtbMl3mh
 apf5C29z8530Kzr+gP+ZA5f5AAAAA==
X-Change-ID: 20261222-mptcp-cmason-fixes-extract1-b48a2764b6b5
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Tao Cui <cuitao@kylinos.cn>, Quanye Yang <quanyeyang@proton.me>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5770; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=ykRzomjAbZdyeygi7QID94uKB0VMkBcilK8SnqyoEko=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1f07zyA5ksKxfMGPrTrXtQrIZtUuWLD3E8fKG594pv
 FNa3qVkdJSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEzkOAPDPxPnM11fbY7Ub1hv
 lF4d3sL0z/aXwJ2mi3Ydc1/n6jAvm8jIcEqpdJXez9T+9Ootk/fJ5JcenTv7ldiXs06NkTNlZDd
 d4gcA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Here are some fixes extracted from the "mptcp: misc fixes" series which
got too big: I would like to send these patches to netdev next, so
adding them here for a first review.

- Patches 1-3: when a listener is closed, or gets another congestion
  control, while clients are connecting to it, do not release its
  subflow context twice, and do not use a pointer to its ULP or CC ops
  modified during its copy: the kernel could crash. Fixes for v5.7, and
  v5.6.

- Patch 4: after a simultaneous connect, reset the MP_JOIN subflows,
  which could trigger a warning, or make the connection fall back to
  TCP. A fix for v5.7.

- Patch 5: with MSG_PEEK, do not skip data after a partly peeked skb:
  the peeked data was corrupted. A fix for v6.18.

- Patches 6-10: about the passive MP_JOIN subflows established while the
  MPTCP socket is owned by the user: do not fall back, or trigger a
  warning, because of the data received on them, do not modify their
  first mapping, do not leak them if the MPTCP socket is closed or
  disconnected at that time, close them if they have been closed in the
  meantime, and detach them from the socket when they are refused. Fixes
  for v6.4, v5.17, and v6.19.

- Patch 11: when received data goes past its mapping, do not pass it to
  the MPTCP socket before a reset, or the part that is not mapped could
  be read at the wrong place. A fix for v6.12.

- Patches 12-14: cap the number of extra subflows with the userspace PM,
  not to wrap this counter, and tolerate its reset on disconnect: a
  warning could be triggered when decrementing it. Fixes for v7.3.

- Patches 15-16: when a 'laminar' endpoint is used again, do not count
  it several times if it is also a 'subflow' one, which could trigger a
  warning when removing it, and use the ID 0 if it is linked to the
  initial subflow. Fixes for v6.18.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes since v4 of "mptcp: misc fixes", also in the patches:
- Patches 1-2: new, for crashes observed when closing listeners, while
  testing another patch.
- Patches 4-5: patches 1 and 4 from v4, with the same code: only notes
  added under the "---", for comments from Clashiko and Sashiko.
- Patches 6-7: new, for issues found by review agents.
- Patch 8: new, Tao Cui's patch, extended to the close() case found by a
  review agent.
- Patch 9: new, for an issue found by a review agent.
- Patch 10: new, for an issue spotted by Sashiko.
- Patch 11: new, for an issue spotted by Clashiko.
- Patches 12-14: new, from Tao Cui and Quanye Yang, with how the issues
  have been found, patch 13 adapted to patch 8, and still decrementing
  the counter once disconnected (review agent), and patch 14 with the
  same Fixes tag as patch 12 (review agent).
- Link to v4: https://patch.msgid.link/20261127-mptcp-cmason-fixes-v4-0-3f393ea8c48d@kernel.org

---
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
Matthieu Baerts (NGI0) (12):
      mptcp: don't release the listener's context twice
      tcp: ulp: fix torn ops when cloning a listener
      tcp: fix torn CC ops when cloning a listener
      mptcp: reset MP_JOIN subflows on simult connect
      mptcp: fix MSG_PEEK after a partly peeked skb
      mptcp: forbid fallback when queuing an MP_JOIN
      mptcp: keep mapping when flushing the join list
      mptcp: close subflows closed while in the join list
      mptcp: detach refused MP_JOIN subflows from the socket
      mptcp: don't pass unmapped data before a reset
      mptcp: pm: kernel: laminar: count used endp once
      mptcp: pm: kernel: laminar: set ID 0 if needed

Quanye Yang (1):
      mptcp: pm: userspace: cap extra_subflows on Netlink subflow creation

Tao Cui (3):
      mptcp: close the subflows from the join list
      mptcp: pm: bound extra_subflows admission on userspace PM
      mptcp: pm: tolerate extra_subflows reset on disconnect

 net/ipv4/inet_connection_sock.c |  6 ++++
 net/ipv4/tcp_ulp.c              |  3 +-
 net/mptcp/options.c             |  7 ++++
 net/mptcp/pm.c                  | 11 ++++--
 net/mptcp/pm_kernel.c           | 13 ++++---
 net/mptcp/pm_userspace.c        | 25 ++++++++-----
 net/mptcp/protocol.c            | 79 +++++++++++++++++++++++++++++++----------
 net/mptcp/protocol.h            | 13 +++++--
 net/mptcp/subflow.c             | 25 ++++++++++++-
 9 files changed, 143 insertions(+), 39 deletions(-)
---
base-commit: 1edf99fef247efe4253b43252a37d28598d61031
base-tree: https://github.com/multipath-tcp/mptcp_net-next.git t/upstream
change-id: 20261222-mptcp-cmason-fixes-extract1-b48a2764b6b5

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

