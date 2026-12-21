Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851147;
	b=aicrgoi+Gs1MSrSnsGue4psv17KEHFQGRzeBsd8rPSGvxGT7ruHj5Xq7TlPdw+n0IvL1
	 LtZIGCsy7/JckELHXvSWJ4RlvfRWRt4V/Fy+M8pbhRk4JAXOG6A4gRNvLntlUXrLdDULP
	 QysPGJEOZ0PKWcho+QPefcXvgIIzuNhaCVu9H28V8PSBpWQbCl3LNTQsu8APuo4wI/+Wx
	 DAupAELWywnard65tvK+9Zq1QAfwoL3iPG/OPCXpjj49Qa1xx4qOaf61oOWDfx7pGJkA3
	 BL+4fR21rMyU+KBSbGf62wPMON24pwlTBn2g/uSjoSyszVPwXRQYpyIJo+l2OdbZDiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851147;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yOKJs9zRv9kwFQm4UQ0yZTLw4pbLEEc1dkG13ZTMrwA=;
	b=xJwrGwtNaTp31B7EhhHiVpTOeeQ4VdUG4/z75IVyInjpRWptc/MSJ22Xsjxd3RXDmdmB
	 wmf8mZ1N9jt459gCXUixdotZzOL/5fdIrKnrukSE4l4zq3f5lpuVWIUQxsfAblE9mesiG
	 +uOT7CCpDPAz/Ea6vVv9zcNeWpwMe4O3BTp+HSdoGwT25TMEA2Bler8CMfRAspTyK0Ww2
	 SmCbCxeqUD5Z2SACxkE7+BMVEItDx0ui0TjViNNNRNOoLho3+i4z2I4mNtLwRjf8dSotD
	 woydq9Jj5EBIC68/Ff5m/RNQAuvnvfmpXginJic1BzFjBhBeBBNd/SdF7PkrrDebLkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EK5JNXRn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02667606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EK5JNXRn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E29881F000D9;
	Mon, 21 Dec 2026 11:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851146;
	bh=yOKJs9zRv9kwFQm4UQ0yZTLw4pbLEEc1dkG13ZTMrwA=;
	h=From:Subject:Date:To:Cc;
	b=EK5JNXRnkU0W5ldZwe3zSq/R6UHyidspn85hDgEHvmxS9/Xye1hpeKSjAAlPLWbzp
	 UdjlZOI7zn4VV1s2VzeDDkm0gr4UMcBVTIGMZYFvS5rduQ25rdg1ilLio/xOXJFwZY
	 77edQcGN/mnQrsBfxNy56JMtOnEoDe1D6FAnP+MH8KlO5/WJ8nN0jDYXFuCYFQLQPb
	 cf0FuYOmO/+D0vwP/9iWhAiTQjH/Gz5Tf+yl+GOp6sMyNIMHs6KSx/6VxtuUgFWDDQ
	 8/EJPNPMvFxU/YjtL1khIH9SN0gVXWH3kbvv3X6wqk9bmE5y8MxZe5Hl2KXRy6TZXx
	 WiQuRrg7rtDWg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-net v7 00/15] mptcp: pm: userspace: properly deal
 with the ID0 case
Date: Mon, 21 Dec 2026 12:05:18 +0100
Message-Id: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XRzU7DMAwH8FeZciYocfO5E++BOKSpswVYWyVdB
 Zr67qQdYkOVuqMV/3925AvJmCJmst9dSMIx5ti1pdBPO+KPrj0gjU2pCTBQTIOgp37wPe1P9Fy
 SuXd+7mDUu4w0MC2CEkIpb0gR+oQhfi36K7kGWxzI2/Upn+t39MOsz83HmIcufS+bjHyJ/A7Vm
 0NHThm1RuvAwNna4csHphY/n7t0WEaNcMMMU9sYFCyg44YZ5F7qFVbdYw82qwrWoGXGSGEtiBU
 m/jDOwG5jomBSSqZUcAIsrDB5w4A/+KacNwvcSdM0BbQrTN1jZhtT8wE0g6pxtfTV/wNM0/QDz
 nhAMGUCAAA=
X-Change-ID: 20260724-mptcp-pm-userspace-id0-case-f074f64466c8
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Gang Yan <yangang@kylinos.cn>, Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6165; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=tlu//MmzC9gpUw/aVR+Sb2ueukjVgALhRS4Mz7OUwp4=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI12X8l1m7YKWlno5v3KNg5fJnS5xmOG4o8e+/sK3Ges
 XfOc40ZHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABO5bsfwT3ubldoKux7N5hXM
 M5LqJuRV+09xrz2n18WvXcjbormgnJFhandY5NpZiQvOt74s8uGeFRmZUybl0bK2c81yv3t8F+8
 wAQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

In MPTCP, the local address and port used by the initial subflow has the
ID "0". It means that when this address and port are used for some
operations -- e.g. creating a new subflow -- they should be linked to
the ID0, and no other addresses and ports can get this special ID while
the initial IP address and port is used.

Instead of dealing with the ID0 case as an exception, add it to the
local addr list, and deal with it like the others, with minor
exceptions. That way, it seems easier to maintain instead of adding new
exceptions at a few places, at the cost of a few more bytes, which seems
OK in this mode.

The first patch fixes the lookup of local addresses with a specific
port, before the next one adds the initial address to the list. The next
ones adapt the dump and the selftests, and remove the exceptions. The
last patches are for mptcp-next: fixes for a selftests helper, the
local_addr_used counter, and the address entries when a subflow cannot
be created, a small cleanup, then Geliang's patches, only removing an
address entry when the userspace daemon asks for it, and adapting the
selftests accordingly.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v7:
- Patch 2: no second ID0 entry when the userspace daemon already added
  one before the "created" event (Clashiko, Sashiko), and describe the
  changes visible to this daemon.
- Patches 4, 6-7, 9, 14: clarify the commit messages. (Clashiko)
- Patch 8: also wait for the sender to close its subflow. (Clashiko,
  Sashiko)
- Patch 13: describe the issue and the change of behaviour. (Clashiko)
- Patch 15: support older kernels. (Clashiko, Sashiko)
- Link to v6: https://patch.msgid.link/20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org

Changes in v6:
- Patch 2: accept a local port when creating a subflow with the ID0.
  (Clashiko, Sashiko)
- Patches 5-7: clarify a comment and the commit messages, including the
  cases of a missing ID0 entry. (Clashiko, Sashiko)
- Patch 9: new, for mptcp-next: Gang's fix for the local_addr_used
  counter, with an exception for the ID0: (Clashiko)
  https://patch.msgid.link/20260723-localaddr-v1-1-ce84b865594a@kylinos.cn
- Patches 10-11: new, for mptcp-next: keep the known addresses when a
  subflow cannot be created, and extend the selftests. (Clashiko)
- Patch 13: keep the helper to remove a new entry after an error, and
  new title. (Clashiko)
- Patch 14: support older kernels. (Clashiko)
- Patch 15: reworded, no RM_ADDR is sent, and new title. (Clashiko)
- Link to v5: https://patch.msgid.link/20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org

Changes in v5:
- Patch 1: moved first, for the bisection. (Sashiko)
- Patch 2: restore the needs_id exception, and keep the ID0 entry when a
  subflow is destroyed, or failed to be created. (Clashiko)
- Patches 3-4: moved after patch 2 for the bisection, clarify the dump
  behaviour, and check the failure in the selftest. (Clashiko)
- Patch 5: only skip the increment: ID0 entries are no longer deleted.
- Patches 6-7: RM_ADDR patch moved before the announce one, and name the
  dependency in both. (Clashiko, Sashiko)
- Patch 8: new, for mptcp-next: fix a selftests helper. (Sashiko)
- Patch 9: for mptcp-next, without Fixes tag: a cleanup. (Clashiko)
- Patches 10-12: new, Geliang's patches, with a conflict resolved in
  patch 10, no wait for an RM_ADDR that is not sent in patch 11, and
  reworded commit messages:
  https://patch.msgid.link/cover.1782513313.git.tanggeliang@kylinos.cn
- Link to v4: https://patch.msgid.link/20261029-mptcp-pm-userspace-id0-case-v4-0-555066fa4292@kernel.org

Changes in v4:
- patch 2: avoid two iterations (Geliang)
- patch 3: move the declaration of the new helper to one line (Geliang)
- Link to v3: https://patch.msgid.link/20260807-mptcp-pm-userspace-id0-case-v3-0-de9088549924@kernel.org

Changes in v3:
- patch 1: split exceptions + set msk port to 0 like before this series
- patches 2-3: new: from patch 1 + fix
- patch 6: use new is_init_id0 helper
- patch 8: avoid conflicts with WIP BPF MPTCP PM patches
- Link to v2: https://patch.msgid.link/20260806-mptcp-pm-userspace-id0-case-v2-0-fea1808e1c57@kernel.org

Changes in v2:
- patch 1: commit msg + local_addr_used and needs_id exceptions
- patch 2: commit msg
- Link to v1: https://patch.msgid.link/20260727-mptcp-pm-userspace-id0-case-v1-0-9877f02a9bae@kernel.org

---
Gang Yan (1):
      [mptcp-next] mptcp: pm: userspace: decrement local_addr_used when remove

Geliang Tang (3):
      [mptcp-next] mptcp: pm: userspace: keep addr on subflow destroy
      [mptcp-next] selftests: mptcp: join: explicitly remove userspace pm addresses
      [mptcp-next] selftests: mptcp: userspace: clear local address entries

Matthieu Baerts (NGI0) (11):
      mptcp: pm: userspace: lookup: match port in priority
      mptcp: pm: userspace: properly handle the ID0 case
      mptcp: pm: userspace: don't dump initial ID0
      selftests: mptcp: join: new ID0 subflow from the right IP
      mptcp: pm: userspace: ID0 is not part of local_addr_used
      mptcp: pm: userspace: no ID0 exception for RM_ADDR
      mptcp: pm: userspace: allow announcing ID0 addr
      [mptcp-next] selftests: mptcp: join: fix userspace_pm_rm_addr helper
      [mptcp-next] mptcp: pm: userspace: keep known addr on connect error
      [mptcp-next] selftests: mptcp: join: check userspace PM local addr
      [mptcp-next] mptcp: pm: restrict in-kernel worker actions to this PM

 net/mptcp/pm.c                                    |   8 +-
 net/mptcp/pm_userspace.c                          | 147 +++++++++++-----------
 net/mptcp/protocol.h                              |   1 +
 tools/testing/selftests/net/mptcp/mptcp_join.sh   |  56 +++++++--
 tools/testing/selftests/net/mptcp/userspace_pm.sh |  25 ++++
 5 files changed, 153 insertions(+), 84 deletions(-)
---
base-commit: 12e3f391026189158e7c4b00ae4693b181b97ecb
change-id: 20260724-mptcp-pm-userspace-id0-case-f074f64466c8

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

