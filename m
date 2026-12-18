Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616778;
	b=SYFhBpz1MsGUhqTksXm3ULmtrc0xlLo0kdXCe03DVo56JG5Pb4QbYT18YwR8qvQJKwKS
	 zQ3Ft6WUGB3gZmsM+sELH/iWNyq87Q1g3fh48DoaPRcXD0hWNxlWxOTbomiy4NmQPQkH9
	 OFO+rGLaFwNJ0vI70VdJo6ViKCFh/XUm3WzusB6oeTnMLYxHm2bhVMDAJN8UG1cBoImli
	 jDn7I9RPH0CWWfokeTbWEv8xEZMlA9/3kF7Kss5e1mQDH0GkxMjVRx+9loOmmiOSDT0iE
	 0J7DK8y1U0LDjEnPCwO+LaBjMXnh5BwGStmxqgv6JYi2RLlhkvDlOlx+DyYVy+HcYNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616778;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LLCVO26PZchDz46ADprw5U+lUyqWSMs0SmIweZigbUc=;
	b=ugyNR+kGs9xP+sID5atwc6k4XwNx7hxhNgCIAqbCTQSrI8cIIbk9hxW3ib+ZKXhBhdDc
	 sQzWEtxBVJydSuEQb1BA97eTTU3PoPLxDBW9gfYwpGWQ3VPB/5LcymLbS04//pDOKulLu
	 w3CTr/rKbQEDyI5/0ZbgwF9sNsBzOkSXSe4L3lG5Os/EpNBaoBktrifgAluW2bpcwV2C6
	 9BibweRiorVYsTKVJCNsXz91vSSHNDPRu7Yvjs8MFaAVuXMShfG1kItUjmYJClvkXfP5I
	 a1ZH5ej9ZLbqgjOFq8FxmxJErs+/nqgMGyQLnjBQbbcXqG9uQENaOgXYbeUkNeckf9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I9p9/pl6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5CA606A339
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 17:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9p9/pl6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2838E1F000D9;
	Fri, 18 Dec 2026 17:59:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616777;
	bh=LLCVO26PZchDz46ADprw5U+lUyqWSMs0SmIweZigbUc=;
	h=From:Subject:Date:To:Cc;
	b=I9p9/pl6BIXbTiSQPs//EA4P8y9jXLuAh5X/7OK1nzf994WYlOz53u3YF9QeT6HkD
	 +A/df71N6NnEJKvvmSoiWzu+LVWgI8oOodBTVbQbtVKoTGD9Zo34YWx7eM0hxN68IM
	 lGtiMw1P3uXARenT2pCjUTHj0LiJI6u/4h1Ta36erv7g+LLTXEv0o385cMvnFo3zm5
	 CvaQxOoVqMknh8AAD3/FrSYOHmoT0fp8n13QRfaaxO1hVH+MvtD2etjYYQQzG6M4xD
	 xnrIaCBw1BlvThRhaUkZzjMGDiCKHI0j1fiyL2fRdxIiax5zGBtQ/DgUlyqNtSeFeB
	 upPN8Ldyy/Iww==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-net v6 00/15] mptcp: pm: userspace: properly deal
 with the ID0 case
Date: Fri, 18 Dec 2026 18:58:13 +0100
Message-Id: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIADx0JWsC/4XPTU7DMBAF4KtUXmM0nvqXFfdALFxn3BpoEtlpB
 Kpyd5wUUVCkdjnyvG+ez6xQTlTY0+bMMo2ppK6tg37YsHDw7Z54aurMEFCDQcmP/RB63h/5qSZ
 L78O8ATz4QjyCkVFLqXWwrAp9ppg+F/2FXYItDez18lROuzcKw6zPy4dUhi5/LU1GsUR+jpqbR
 0fBgTtrTAT0bufp+Z1ySx+PXd4vp0a8Yhb0bQwrFskLC5ZEUGaFbf9id5ptK9aQA2uVdA7lCpO
 /mAB0tzFZMaUUaB29RIcrTF0xFHe+qeZmUXhlm6aC7h82TdM35KoDPRgCAAA=
X-Change-ID: 20260724-mptcp-pm-userspace-id0-case-f074f64466c8
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Gang Yan <yangang@kylinos.cn>, Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5649; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=VuDAEpAHF6mQozp90yL9PT3dRnaZCgG5ziJiLUWf7pU=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJVS2onPpZ6rLJr2Ua3FR/qDuz5V8Xz0Ssj4eZf8xn1k
 suqZpcFdpSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEyktY7hn7F07i132Y5pz0RP
 ZP+KYU3luprwJsLvlfvck9VSBv0nTzL8T+fYfeg9p+k/Fz4z7uMtFgUHIy9Lhn1SDvz5WNu/8+V
 KXgA=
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
address entry when a REMOVE_ADDR is sent, and adapting the selftests
accordingly.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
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
 net/mptcp/pm_userspace.c                          | 140 +++++++++++-----------
 net/mptcp/protocol.h                              |   1 +
 tools/testing/selftests/net/mptcp/mptcp_join.sh   |  54 +++++++--
 tools/testing/selftests/net/mptcp/userspace_pm.sh |  14 +++
 5 files changed, 133 insertions(+), 84 deletions(-)
---
base-commit: df3733e1447184a403527cdca076d380193536c1
base-tree: https://github.com/multipath-tcp/mptcp_net-next.git t/upstream
change-id: 20260724-mptcp-pm-userspace-id0-case-f074f64466c8

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

