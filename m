Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656596;
	b=2HCMuVeZ8oDoD21s6xTPmG1jmHB4gAMO4iv/hfH1EKtNvbcqOKF0ONbAdnGzhCIdDy2+
	 jOqxU0kTSbBffbwjdYg8i3K2G0cj1+glt2Lyd6VhHCBKbooL1qSfdLt6V6bDX8xGJ7OEm
	 PIlR/7wsNggo6WWz6YEUU3Ol4Mh/RpZd/RTS4kkH3kwX1qqA5pqbj8wMMrU0uA9UfFsix
	 oAQEmJiOOuSvMRRL/lfW1wo9Qd7Yfgbs8slt0Ywxw6iz7eymSDFSJSzsqzrqHuwCY7WHh
	 CsyWzBz+6YsReeeGZJgPhSHlvRMkOzuTLajvEDR9EjqB51pUqb4hE6gy6jwtNNtYLIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656596;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=KK90aKqhrs+Fo1WR+Y/dmAcIPrRjuzPRndw/SK+KbfI=;
	b=MRuPJ0cvftzWAMa0YWzIS3Bkp8GyStQcypRfUDNhLAo9qOofvaqGZ8k4ny+2eBvToeqo
	 iy9jPGqmdT6su2VNyYWeYu6KrL7oRMeF1P2TZyd23Xa+jgTNjbMKBz8NtUMPcL9LGao0i
	 ko0mF6Q2NrPFH2Pnt5v3tLaxD3nfg5COHWUIxhCjnN6aE6OuXh76jvRYkCatharqj9buS
	 jkB4qIwqOJcQyVhbDqaAP5HyJ4WtiYFKPJumeoYruVFtGakHjwGQbS3lnSSugeS7fXTny
	 mHqw4Fw27AhvHp6Xhl7KkIvutxA0wunjGVvrzfLReBByd26PsBOw1/oweV1CqGLayPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SLrH+ZK/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4AA606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLrH+ZK/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABA261F000DA;
	Wed, 30 Dec 2026 18:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656596;
	bh=KK90aKqhrs+Fo1WR+Y/dmAcIPrRjuzPRndw/SK+KbfI=;
	h=From:Subject:Date:To:Cc;
	b=SLrH+ZK/WTDIpQ38y3HSxv87XhGAdbffp12qiD3ABiZCiMDAT4LOc053C1juFS4kR
	 wNtFmpYGnbDDTORettK3cCpKBQem8WA7yWsfQJi6MMldI3K068jLNbU1UQQZoHwcFq
	 5XlpgQcqK0lDjOztd3GZAB0/rnaAC4q3kglfyE3HwQP277hYhbcBPwgbZxytPVWVwi
	 +5Y/6HS0afsthoj9FHAO8EIlP7cWIm5HEfhZupfwlYhacPOOGzUNuuHB/Irn2Kqzry
	 /KUDYBw5KL4THZMTUBa4uC9Aqh9+QdFM+XAp91uVao6Ohko0W2kW4NeYPKVatbhz5H
	 6KXjrZ0HYIW0w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-net v11 00/21] mptcp: pm: userspace: properly deal
 with the ID0 case
Date: Wed, 30 Dec 2026 19:49:33 +0100
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XSzU7DMAwH8FdBORPkuPnkxHsgDmnibAXWVW1Xg
 aa9O2mHWFGk7pjG/vkfuWc2UN/QwJ4fzqynqRmaY5sPQjw+sLD37Y54E/MHhoAaDEp+6MbQ8e7
 AT7l16HyYK4AHPxBPYGTSUmodLMtC11Nqvhb+lV0bWxrZ2/VqONXvFMZZn4v3zTAe++8lyiSWl
 t+hZnPoJDhwZ41JgN7Vnl4+qG/p8+nY75ZRE94wC3obw4wl8sKCJRGUKbBqjd1JVmUskgNrlXQ
 OZYHJP0wAum1MZkwpBVonL9FhgakbhuLOM9WcLAmvbIwZdAWm15jdxvS8AANYRV+rUJULMCsMx
 TZmMuYTOVRQ2RBKzK4x3MZsxmQi9GS1UhQKzK2x7Z97chmrMVYxFwtSdYEJWGt31ilgziZ1SlZ
 Tner4j7tcLj/XIRBSnAMAAA==
X-Change-ID: 20260724-mptcp-pm-userspace-id0-case-f074f64466c8
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Gang Yan <gang.yan@linux.dev>, Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10422; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=awoc1sokjqKeLTmmVyZR/HXlmSTlpQNMvGfxavSr2+g=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNg1z1j1j28qgbsj+SC17+dvFORotv2lpX7D8cVtx68
 /3T43LzOkpZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACaiH83wP895f8il7yrTp5yw
 szrM7nrMM4rxsN4mpawz0nfl/k4wncbwv2hNSkzyvPrUk7c5D4TtYTugIBqt77vE64fF7QeHX2k
 F8QMA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

In MPTCP, the local address and port used by the initial subflow have
the ID "0". It means that when this address and port are used for some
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
ones adapt the dump and the selftests, ignore the closed subflows when
removing an address, and remove the exceptions.

The last patches, from the ninth one, are for mptcp-next: fixes for the
ID of the initial address announced with another port, the MP_JOINs when
the listening socket is not bound to the same address and port, the
commands received after a disconnect, a selftests helper, the
local_addr_used and add_addr_signaled counters, the address entries when
a subflow cannot be created, and the errors not reported by the
selftests tool, a small cleanup, then Geliang's patches, only removing
an address entry when the userspace daemon asks for it, and adapting the
selftests accordingly.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v11:
- Rebased: conflicts with the new limit of subflows with the userspace
  PM.
- Patch 1: same lock for the lookup and the new entry. (Clashiko,
  Sashiko)
- Patch 6: new, for an issue spotted by Clashiko: RM_ADDR queued for a
  closed subflow.
- Patch 7: same lock, and only one allocation, when adding the ID0 entry
  back, and commit message. (Clashiko, Sashiko)
- Patch 10: new, for pre-existing issues spotted by Clashiko and
  Sashiko: MP_JOINs rejected if the listening socket is on 0.0.0.0, with
  the userspace PM, or with a transparent proxy.
- Patches 7-9, 11, 19: notes about what is not handled.
- Link to v10: https://patch.msgid.link/20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org

Changes in v10:
- Patch 6: don't use the ID0 for the initial address if it is now linked
  to another one. (Clashiko, Sashiko)
- Patch 8: get the ID when checking the port, instead of looking at the
  list twice. (Clashiko, Sashiko)
- Patch 9: also when getting and dumping addresses. (Clashiko)
- Patch 15: mention the token in the usage, and use memcpy(). (Clashiko)
- Patches 1, 4-7, 9-12, 14-15, 17: notes about what is not handled.
- Link to v9: https://patch.msgid.link/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org

Changes in v9:
- Patch 1: no port for the entries added by the kernel, not to use a new
  ID for each subflow. (Clashiko)
- Patch 2: describe what happens when using the ID0 with another
  address. (Clashiko)
- Patch 5: use the same helper to add the initial ID0 entry, not to add
  an address twice. (Clashiko)
- Patch 6: add the ID0 entry back when a new subflow is using the
  initial address, or use the new ID of this address. (Clashiko)
- Patch 8: new, for mptcp-next: in-kernel PM: use the right ID when the
  initial address is announced with another port. (Clashiko)
- Patch 9: new, for mptcp-next: don't apply a command to the next
  connection after a disconnect. (Clashiko)
- Patch 10: also wait in the other subtests destroying a subflow.
  (Clashiko)
- Patch 14: more checks, and name the validated commits. (Clashiko)
- Patch 15: new, for mptcp-next: report the dump errors. (Clashiko)
- Patch 17: describe what happens to the flags, and update the Netlink
  specs. (Clashiko)
- Patch 18: also check that no RM_ADDR is sent. (Clashiko)
- Patch 19: mark the test as failed after an error, without exiting.
  (Clashiko)
- Patches 3-4, 6-7, 11-13, 17: notes about what is not handled.
- Link to v8: https://patch.msgid.link/20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org

Changes in v8:
- Patch 7: only accept the ID0 if it is explicitly set, and without a
  port. (Clashiko, Sashiko)
- Patch 8: also wait for the peer to close the destroyed subflow.
  (Sashiko)
- Patch 10: new, for mptcp-next: fix the add_addr_signaled counter when
  an address is announced again.
- Patch 14: only add a new entry if the connection is established, not
  to remove the initial ID0 one after an error. (Clashiko, Sashiko)
- Patch 15: don't exit while the test is still running in background.
  (Clashiko, Sashiko)
- Link to v7: https://patch.msgid.link/20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org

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

Matthieu Baerts (NGI0) (17):
      mptcp: pm: userspace: lookup: match port in priority
      mptcp: pm: userspace: properly handle the ID0 case
      mptcp: pm: userspace: don't dump initial ID0
      selftests: mptcp: join: new ID0 subflow from the right IP
      mptcp: pm: userspace: ID0 is not part of local_addr_used
      mptcp: pm: ignore closed subflows when removing addr
      mptcp: pm: userspace: no ID0 exception for RM_ADDR
      mptcp: pm: userspace: allow announcing ID0 addr
      [mptcp-next] mptcp: pm: kernel: use announced ID for initial addr:port
      [mptcp-next] mptcp: check the port the MP_JOIN was sent to
      [mptcp-next] mptcp: pm: userspace: no cmd after a disconnect
      [mptcp-next] selftests: mptcp: join: fix userspace_pm_rm_addr helper
      [mptcp-next] mptcp: pm: count re-announced addr only once
      [mptcp-next] mptcp: pm: userspace: keep known addr on connect error
      [mptcp-next] selftests: mptcp: join: check userspace PM local addr
      [mptcp-next] selftests: mptcp: pm_nl_ctl: report dump errors
      [mptcp-next] mptcp: pm: restrict in-kernel worker actions to this PM

 Documentation/netlink/specs/mptcp_pm.yaml         |   6 +-
 net/mptcp/pm.c                                    |  36 ++--
 net/mptcp/pm_kernel.c                             |   1 -
 net/mptcp/pm_userspace.c                          | 241 +++++++++++++---------
 net/mptcp/protocol.h                              |   3 +-
 net/mptcp/subflow.c                               |  20 +-
 tools/testing/selftests/net/mptcp/mptcp_join.sh   |  74 +++++--
 tools/testing/selftests/net/mptcp/pm_nl_ctl.c     |  17 +-
 tools/testing/selftests/net/mptcp/userspace_pm.sh |  34 +++
 9 files changed, 293 insertions(+), 139 deletions(-)
---
base-commit: b9ec3d23740e087b79ac413204ba95bdd168c478
change-id: 20260724-mptcp-pm-userspace-id0-case-f074f64466c8

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

