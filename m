Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943342;
	b=t7DbVXix1Wadl0dtgdH8NOSQiywnKhK24XjgUzbAh8Qf2XFbctyZrjBXo4FHgYeyStpD
	 pNzBqHQqF3Urp3yTeNcg6tumf05ek6oHyHpNFOrj18H+RHKWdvlh+bBK05QWLgdplBzww
	 JMJ06CNm29Dx95d9d8fqVz9PmQg2JNlJcewzcJ9zS4rwApjNRoMMZMPIyz595zt+D6pw1
	 uHWhuzTz2mr1OdT1+Et3W2jGqQiJ+VcBYG5C67KRrwybVzQjeg5uA6NW/5XnQLV1n0Z1P
	 ZjqGjK3E+Xbm/QeW2OHjINzytcbvpqKbIckeTRYQlX+SvRLd3k5deHovU+phFD8tf6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943342;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=743TRDCtVm9s08CGJ+OcO+MDuvOKjUsDC0phP0D/9p4=;
	b=pjEMya2vqGC+OFWaU/HP3MXcK7rJIU6yCAjhlJY3etv+q5vxtJfKYLMnYBHBE8Y3ZoI+
	 i1al6mRJqyYmRevVtonxvu1OSdu3dyJ6BFwusjUxNBayIhLimK3g7bMoEFpat+BBPPlTj
	 5Qm5b4iIOBku5AuXZ+R0AFpzDU9BaUytFQbCofcPz1lAJkS3HD/HoeqnaeDqNXr64Agkt
	 C1VS2/rKmE7li+AYNmnVi6KTkCD3mHqa38zwkN7yX/RDLuxsUye3IBUWxc64g37b4nK29
	 XvHBnykAVY8rieNclF5fRnJFRGfi2AFClhdCEY/SbWHSOqnJ3kaqUlCglxCCaCY1GIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AbcOfo/u";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D585606A333
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 12:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbcOfo/u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05ED51F000D9;
	Tue, 22 Dec 2026 12:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943341;
	bh=743TRDCtVm9s08CGJ+OcO+MDuvOKjUsDC0phP0D/9p4=;
	h=From:Subject:Date:To:Cc;
	b=AbcOfo/ublD5zdpZVs5QeGjoCu1oqrJRJvfmQbarJhO/vK7HVoMe4hsiuWYo60Yud
	 9q01nU2Eis56nwwfXvQ2RTCw7yWaV5wUROZiRyP7cyet7ui12anEG5PKYPKZ9+fKpH
	 22Tg2jx8yDfqNaiIXRcO5Kkxu/QIc/gD4N4l+F2eav2zjbr6bRpuVjsDzqmuLIaBTg
	 9iNJLHi3ssF4QJL9zaU7m6oPk6Mkt4MHtdyVXGCqNFuo7e1jpEvJ6kgE2qMt1QwiBp
	 7Zv9oYkGlOdWPhX65I5rYapQd2cvIvrgHiIIWL2AsrsWbBAFX/K4K5YZDFI4svGCFT
	 LX1gzvnTLLbww==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-net 00/13] mptcp: misc fixes: extract 1
Date: Tue, 22 Dec 2026 13:41:27 +0100
Message-Id: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAP5vKmsC/yWM0QrCMAxFf2Xk2YANWxV/RXxoY9QK60oTZTD27
 9bt8XDvOQuo1CQKl26BKt+kacoN3KEDfoX8FEz3xkBH8o6IcCzGBXkMOmV8pFkUZbYa2BzG/hz
 o5Pvo4wCtUKpsjxa4wi5mMbjtk37iW9j+dVjXH1/wptuKAAAA
X-Change-ID: 20261222-mptcp-cmason-fixes-extract1-b48a2764b6b5
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Tao Cui <cuitao@kylinos.cn>, Quanye Yang <quanyeyang@proton.me>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4157; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=UK6LExDQh7j2tuZcY88hAlw1Z+UOQXgMlOigHHVOJXw=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1CuSvHXDYv9x74rYrwrnfteeYze1UPXn4w2OeK5YpK
 szmW9L7O0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACaitpiRYbX33r+pYusfBMa9
 yUzcYbPNzStBZdZDuR/Ze49VMdrbujIyzGk0XXl35uW6O3PjGdee7rkRNa3f/pPHl3WPknZo7Uy
 zZwAA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Here are some fixes extracted from the "mptcp: misc fixes" series which
got too big: I would like to send these patches to netdev next, so
adding them here for a first review.

- Patches 1-2: when a listener is closed while clients are connecting to
  it, do not release its subflow context twice, and do not use a pointer
  to its ULP ops cleared during its copy: the kernel could crash. Fixes
  for v5.7, and v5.6.

- Patch 3: after a simultaneous connect, reset the MP_JOIN subflows,
  which could trigger a warning, or make the connection fall back to
  TCP. A fix for v5.7.

- Patch 4: with MSG_PEEK, do not skip data after a partly peeked skb:
  the peeked data was corrupted. A fix for v6.18.

- Patches 5-9: about the passive MP_JOIN subflows established while the
  MPTCP socket is owned by the user: do not fall back, or trigger a
  warning, because of the data received on them, do not modify their
  first mapping, do not leak them if the MPTCP socket is closed or
  disconnected at that time, close them if they have been closed in the
  meantime, and detach them from the socket when they are refused. Fixes
  for v6.4, v5.17, and v6.19.

- Patch 10: when received data goes past its mapping, do not pass it to
  the MPTCP socket before a reset, or the part that is not mapped could
  be read at the wrong place. A fix for v6.12.

- Patches 11-13: cap the number of extra subflows with the userspace PM,
  not to wrap this counter, and tolerate its reset on disconnect: a
  warning could be triggered when decrementing it. Fixes for v7.3.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes since v4 of "mptcp: misc fixes", also in the patches:
- Patches 1-2: new, for crashes observed when closing listeners, while
  testing another patch.
- Patches 3-4: patches 1 and 4 from v4, with the same code: only notes
  added under the "---", for comments from Clashiko and Sashiko.
- Patches 5-6: new, for issues found by review agents.
- Patch 7: new, Tao Cui's patch, extended to the close() case found by a
  review agent.
- Patch 8: new, for an issue found by a review agent.
- Patch 9: new, for an issue spotted by Sashiko.
- Patch 10: new, for an issue spotted by Clashiko.
- Patches 11-13: new, from Tao Cui and Quanye Yang, with how the issues
  have been found, patch 12 adapted to patch 7, and still decrementing
  the counter once disconnected (review agent), and patch 13 with the
  same Fixes tag as patch 11 (review agent).
- Link to v4: https://patch.msgid.link/20261127-mptcp-cmason-fixes-v4-0-3f393ea8c48d@kernel.org

---
Matthieu Baerts (NGI0) (9):
      mptcp: don't release the listener's context twice
      tcp: ulp: fix torn ops when cloning a listener
      mptcp: reset MP_JOIN subflows on simult connect
      mptcp: fix MSG_PEEK after a partly peeked skb
      mptcp: forbid fallback when queuing an MP_JOIN
      mptcp: keep mapping when flushing the join list
      mptcp: close subflows closed while in the join list
      mptcp: detach refused MP_JOIN subflows from the socket
      mptcp: don't pass unmapped data before a reset

Quanye Yang (1):
      mptcp: pm: userspace: cap extra_subflows on Netlink subflow creation

Tao Cui (3):
      mptcp: close the subflows from the join list
      mptcp: pm: bound extra_subflows admission on userspace PM
      mptcp: pm: tolerate extra_subflows reset on disconnect

 net/ipv4/inet_connection_sock.c |  2 ++
 net/ipv4/tcp_ulp.c              |  3 +-
 net/mptcp/options.c             |  4 +++
 net/mptcp/pm.c                  | 11 ++++--
 net/mptcp/pm_userspace.c        |  7 ++++
 net/mptcp/protocol.c            | 79 +++++++++++++++++++++++++++++++----------
 net/mptcp/protocol.h            | 10 ++++--
 net/mptcp/subflow.c             | 17 ++++++++-
 8 files changed, 107 insertions(+), 26 deletions(-)
---
base-commit: 742c788d9c8141d6f0442f4513801179fb900132
base-tree: https://github.com/multipath-tcp/mptcp_net-next.git t/upstream
change-id: 20261222-mptcp-cmason-fixes-extract1-b48a2764b6b5

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

