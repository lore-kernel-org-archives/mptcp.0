Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952464;
	b=4QeP4uUyd9kuWWA8Npg2Ecw6dFbupjop0l01J0XnHINb4aaPRiEfDbKy2l4W8gvfOQ5L
	 8nmPRge+7ucxEC0Fo2nrMwdTK7OwUoZaev/Z27XNBfBc0OdFdnItdEnlhPKzKqLx5XDF8
	 cDn927dC/V7XytLlEEG+DCKUCqBS/jQA5taFD6TRnNgFqQ/lI2zfXg22PtFeJ7DJR1p5E
	 LAHLa9xYdHZkrAg6E/VYsnPqmoN4Fin71TnvpM1642uBjsxIG0dGjfs3qw1+4Za+VdHwE
	 Yl6+yCJKrDuoKLEs2m0HBvOFzdcynq/tTx68h5krQt+95dwHBggSD3NjKGl1ui6dT4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952464;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gLgqMbfnqSxP9Pd1INlx1uPPz2H5bqaqIN//oRenisw=;
	b=P2wqqEaEsopvtRSPh+EDfis+hYs5/5e7505H3tPoPoqeMy09oT2gGlz308GSB32YTFh6
	 3Bc9vwl2WXyh/qqV7moBivfpGOU7etevlRbpxOO/1Dds4+hczfpOp5XPL3KIPHn8kkQ9H
	 8+igd6lenpOn9zEWzjuu9kxHAM6Lh1L0a+f1VFti/bqRiNRiKyWEbSQ1Z0XfQyefLa6SP
	 wVbdj74AjPn1Pkor9h20D8MpA3OWPrMFMLwDUwlOOxhmvmh/K9fqjJHW048uICSJqc2bl
	 ArEOAuHY7Ygml63/CNkp4cNhVgduCTFarkIvki0+sInpqTgYpPp/5bf961ZczCoPrBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fn97gBPl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37832606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fn97gBPl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 143031F000D9;
	Tue, 22 Dec 2026 15:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952463;
	bh=gLgqMbfnqSxP9Pd1INlx1uPPz2H5bqaqIN//oRenisw=;
	h=From:Subject:Date:To:Cc;
	b=fn97gBPlBfBcQXn+cy2B+X4hcqpJO1PafBPLvBmZtdPYoaLAIKaoqZ0wAMrgi1Tig
	 M+H154XPTdekB/ZXQkPDGC5Tn2HbAlatSK+cN96r+VPeIlZPpU+KkG43+gEUYVFunY
	 TYVXqaJ0uDZ/i1e0xmmoDCUIDcMnt6JStVEt4EaJjSJkKKv6Uj/mOa5HhxzOC+rho+
	 8nIjWiyPn/xwGoRonBDpL16RG1bfZFObwq94XqvCu0QvSvWOaHVGRgamgydN8Medud
	 KFAKLrHDUQMM0+dgBnBnHMwCM0lC0hUbgaxpMbU7wuM+FdbdR7JxZXMCcmFUJTFubT
	 mTFPBjpjfdI/w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-net v8 00/16] mptcp: pm: userspace: properly deal
 with the ID0 case
Date: Tue, 22 Dec 2026 16:13:01 +0100
Message-Id: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAISTKmsC/4XRzW6DMAwH8Fepcl4mx+Szp73HtEMITsu2AiIUb
 ar67gt0WpmQ6NGK/z878oUl6mtKbL+7sJ7GOtVtkwv7tGPh6JsD8brKNUNADQYlP3VD6Hh34ue
 cTJ0PUwfw4BPxCEZGLaXWwbIsdD3F+mvWX9kt2NDA3m5P6Vy+UxgmfWo+1mlo++95k1HMkd+hZ
 nPoKDhwZ42JgN6Vnl4+qG/o87ntD/OoEe+YBb2NYcYieWHBkgjKrLBiiT3YrMhYRQ6sVdI5lCt
 M/mEC0G1jMmNKKdA6eokOV5i6YygefFNNm0Xhla2qDLoVppeY3cb0dAADWFS+VKFYH8AsMBTbm
 MmYj+RQQWFD+I9dr9cfQCt887ICAAA=
X-Change-ID: 20260724-mptcp-pm-userspace-id0-case-f074f64466c8
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Gang Yan <yangang@kylinos.cn>, Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7033; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=6HVnTgfwb+Gl1eJ8h7bBOP/KG7v4uefUiO8XmaoPEq8=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1Jh/irzaI/xD8zUvA705ykbHIolv3D8Ze278zh/WY3
 LsfUu4bO0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACYiFMHIsCTfR/XqWdbLz62q
 A5Pm+ubPPaPvefWX+BvmvazzSyR/pjD8d9xU/PDyITWnV2tqk5QeSzfkGHvvqj17z8qj/4vK9vx
 uPgA=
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
local_addr_used and add_addr_signaled counters, and the address entries
when a subflow cannot be created, a small cleanup, then Geliang's
patches, only removing an address entry when the userspace daemon asks
for it, and adapting the selftests accordingly.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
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

Matthieu Baerts (NGI0) (12):
      mptcp: pm: userspace: lookup: match port in priority
      mptcp: pm: userspace: properly handle the ID0 case
      mptcp: pm: userspace: don't dump initial ID0
      selftests: mptcp: join: new ID0 subflow from the right IP
      mptcp: pm: userspace: ID0 is not part of local_addr_used
      mptcp: pm: userspace: no ID0 exception for RM_ADDR
      mptcp: pm: userspace: allow announcing ID0 addr
      [mptcp-next] selftests: mptcp: join: fix userspace_pm_rm_addr helper
      [mptcp-next] mptcp: pm: count re-announced addr only once
      [mptcp-next] mptcp: pm: userspace: keep known addr on connect error
      [mptcp-next] selftests: mptcp: join: check userspace PM local addr
      [mptcp-next] mptcp: pm: restrict in-kernel worker actions to this PM

 net/mptcp/pm.c                                    |   9 +-
 net/mptcp/pm_kernel.c                             |   1 -
 net/mptcp/pm_userspace.c                          | 166 ++++++++++++----------
 net/mptcp/protocol.h                              |   1 +
 tools/testing/selftests/net/mptcp/mptcp_join.sh   |  62 ++++++--
 tools/testing/selftests/net/mptcp/userspace_pm.sh |  25 ++++
 6 files changed, 178 insertions(+), 86 deletions(-)
---
base-commit: 742c788d9c8141d6f0442f4513801179fb900132
base-tree: https://github.com/multipath-tcp/mptcp_net-next.git t/upstream
change-id: 20260724-mptcp-pm-userspace-id0-case-f074f64466c8

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

