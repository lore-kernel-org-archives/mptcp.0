Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421198;
	b=PUB4XquNja/Sd/rKNM2kQIhohgruVSgo+GRTL6zN1CQ7evedEdVn2V3XxQqSHCS27WbB
	 3NUN4Akwe3AENI2p3wlMg16Dh4igRMAwefl+6traRTisYcT74pb9yUWN2wEzd8psUPorY
	 WBeOpv7OQULB8pFYNBFo0wbyoF83td+rSkGXhm3EwpVGO1kBjeDajd00IPS1RTVAM6a0u
	 qctNq4LWDIAua2HVIrLfvbR9AOSQQRzcds3mQ8sTNd9RNYLK35dU57IORUVfnVmBHjUbc
	 WJ0YchcIX6czZw3eywbi4RupSxHijPPTvcC0+wWI0QG+XkuBGrhIcWMsvD0AOLcBRwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421198;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0DC6exzZ3uQ4JfSX9fp9V0M/a+4Y0oWqZXMDUeYzGjs=;
	b=HMQPiJ2IqhxCjrWEtbuPQW1N7TQMaReYMB7w3yP4JLMjgxhej/f1aRtVUFcGuKH2NbXQ
	 NV7dhiho06RIzBpWFWxMxukXSlHkkBL0jSbZvOgPjT54DRVJQkRodqWlJTjAtxtk8uBy4
	 Cm0LLHyaue6bZoIqRmaObQWzYLdW5s3geiTJkH664CTJvwKUMoxAq6uwsMKKmNsZJ1nSj
	 hFcgSVWtw+ta86ri6Vc8KzizXezSj07/prrv/CtOQMZobQnxjhBON0d7ohfKM0QZki7ss
	 2x/nu4nUZXXSBUxWQ2cTucm4mcrJGArOnDI+6IzYufMbzBUTt0bsvrFiua+k/FNwVAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BwITAP/Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6700606A31D
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BwITAP/Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 692931F00936;
	Wed, 16 Dec 2026 11:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421198;
	bh=0DC6exzZ3uQ4JfSX9fp9V0M/a+4Y0oWqZXMDUeYzGjs=;
	h=From:Subject:Date:To:Cc;
	b=BwITAP/Qb6dxErzG0HapVfL1xedBiCMOrStgRz/WalO1HFWMCi4bvkHH4a2PawBHG
	 g6g1+45DzLwT5wqQdH9LyOUf+6shgpQuD+/Ezurtj/hnJq8a7hmaYkG7zqhJ4EWMYp
	 fOejq4A4vynYAP+9z3opa15fxoA7yAhcxlqj3lKOZHCRrIUMQWi1hDrPKtFaOpEwz/
	 Qd6I0xoMTzPPpT5iBSejFel7ChDymD/FCruOG3WvC7/SptGCbl/BKVeJPQY8I12LJd
	 1E3pahzkMH4/h9OvxMY9OIy+HGKxqFYjjsy4rZNtEB9JTemmNX++TfhN+qN3fnFyK1
	 qv7rPEogXrteQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-net v5 00/12] mptcp: pm: userspace: properly deal
 with the ID0 case
Date: Wed, 16 Dec 2026 12:39:38 +0100
Message-Id: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XOy07DMBAF0F+pvMZoPPWTFf+BWLjuuDXQxLLTC
 FTl33FSxEOVwnI0c8+dC6tUElX2sLmwQmOqqe/aoO42LBx9dyCe9m1mCKjBoOSnPITM84mfW7J
 mH+YL4MFX4hGMjFpKrYNlTciFYnpf9Cd2DXY0sOfrqp53LxSGWZ+Pj6kOfflYPhnFEvkqNaulo
 +DAnTUmAnq38/T4SqWjt/u+HJaqEX8wC3odw4ZF8sKCJRGUucG2v7F/Pts2bE8OrFXSOZQ3mPz
 GBKBbx2TDlFKgdfQSHf7Bpmn6BJh0nBbLAQAA
X-Change-ID: 20260724-mptcp-pm-userspace-id0-case-f074f64466c8
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4341; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=CWKdnhIVLnRMae1F8RslZGjn2iMZdpy6K8/lKQEX87U=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVKlorDD7H+AetN2Y5Y8Z7ZuWZpbYLpMPS3p6I7Fu97
 NESaZaojlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIm8tWL4n1e/+0Df5MhZBmvU
 C2MWMW0O13TsOhK5ZtqGDw2HY4PfvGVk6BRryvoVnFCRGsA563zcnxeXmEKvMM6/XPbqwK0rr0Q
 PsQAA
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
last patches are for mptcp-next: a selftests fix, a small cleanup, then
Geliang's patches, only removing an address entry when a REMOVE_ADDR is
sent, and adapting the selftests accordingly.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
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
Geliang Tang (3):
      [mptcp-next] mptcp: pm: userspace: drop delete_local_addr helper
      [mptcp-next] selftests: mptcp: join: explicitly remove userspace pm addresses
      [mptcp-next] selftests: mptcp: userspace: send RM_ADDR between server and client

Matthieu Baerts (NGI0) (9):
      mptcp: pm: userspace: lookup: match port in priority
      mptcp: pm: userspace: properly handle the ID0 case
      mptcp: pm: userspace: don't dump initial ID0
      selftests: mptcp: join: new ID0 subflow from the right IP
      mptcp: pm: userspace: ID0 is not part of local_addr_used
      mptcp: pm: userspace: no ID0 exception for RM_ADDR
      mptcp: pm: userspace: allow announcing ID0 addr
      [mptcp-next] selftests: mptcp: join: fix userspace_pm_rm_addr helper
      [mptcp-next] mptcp: pm: restrict in-kernel worker actions to this PM

 net/mptcp/pm.c                                    |   8 +-
 net/mptcp/pm_userspace.c                          | 126 ++++++++--------------
 net/mptcp/protocol.h                              |   1 +
 tools/testing/selftests/net/mptcp/mptcp_join.sh   |  28 +++--
 tools/testing/selftests/net/mptcp/userspace_pm.sh |  14 +++
 5 files changed, 86 insertions(+), 91 deletions(-)
---
base-commit: df3733e1447184a403527cdca076d380193536c1
change-id: 20260724-mptcp-pm-userspace-id0-case-f074f64466c8

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

