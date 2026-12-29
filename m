Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546068;
	b=AvxfEJkSed3nuncSFiNfYZm4kQGzLOj/WJoaT0gy5b2hMK4r3Qgr534JJQ82uMAY38TP
	 wrd4mD0KfSQC0cTyN3jPv4osAPKk0X/Wp1ZtpdbgsB3nIMLzKRKgTvc+WdOBEmdy5xAUd
	 Z7AI0I8B9Oh8XIAoffUpbYjiK8T4v0bYbTF4YHNttl172h12MxcV5KpJtFrF2BTXm92Mx
	 y5JuBzz2DHcw6xd659IdQgWF4Srx4k5X39P6bgHlJS+1S544kNYta3IUQ42raxJs9OrcQ
	 6fWOmWVatWS1+fLsQzAVQxXorg5ZKbjyGYA0jvuIarG0/xG4AxPnUDQw3ddVtHCk4jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546068;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yZ68ltJtAhv6JXjGziUFO//nY0rnMv78ZAyPSOk8RA8=;
	b=dmGusnl4OfU2fqTqN9hFEVLji96Q+Wym2mZebFSUhOY4IV4kxkvVQj1WgWCyBAkZGEI7
	 mbSILFoQVKO7rizpYHKWYKJj/PZAbVKh1n3/PqAtCpqBIjTh5lv+Q5kihDi5V9KbrCHs5
	 bSkiFxtU46cf6uUdcRqDgp/5RwcZNzoRxUPgZX8frpms7LHQ7UqAhQgTs6UyeL3AN3yBL
	 CFWGX26DXHe+QY1wbi2UeJyCPf93pYs5H2TNPQIrKHmQE6bp1+Y0+uy4sYmOVJUpXsbh2
	 DPcS3/piIutkdmepRAuFlJgdcaqlxux8Jvu2ARvppeG0hoGKUIVfcDYyq7sX8Q3NjDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGLT249m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88CBE606A330
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGLT249m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6D9C1F008B0;
	Tue, 29 Dec 2026 12:07:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546068;
	bh=yZ68ltJtAhv6JXjGziUFO//nY0rnMv78ZAyPSOk8RA8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iGLT249mkUldocF/+VLatalRAhJZS9U1o6l8OXwVVWgZ8evy/1sxspUOOPMj3kCz7
	 DAIt7Q5ciAbrYP2DmlstDnRfrEhEbHJ6Y14kPP7AKpiIPyvuPkna/bXwGQ+KVqiGbv
	 qyOt7aarLjK86fMgHERshk86crn+DIaWhOui2i/SSKvPhHsgrS9WPASbPuTTwWS49U
	 +cbvqFWa51xnDG4s3d5uZcyP5Cy18yaDnbHxwMSE0FwdTKvYmVBQCVAcBSyt46fPiJ
	 l+GW+MQ+Qq+GK19/N8+3/+PEKY2f1B+9dwe7sHMS4ye9KChdW4oCR0PZZWGXSBtRa9
	 leUuiisFLOrow==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:06:08 +0100
Subject: [PATCH mptcp-net v10 03/19] mptcp: pm: userspace: don't dump
 initial ID0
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
Message-Id: <20261229-mptcp-pm-userspace-id0-case-v10-3-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1909; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=pLqZ+vNQOdpgM6OpC0fu3uxBdkmaNQH3mbNzryhBfYA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNF7X2H4kOXi+4YvbyTY0HO3fXrEjdUR8eutv+ikvR/
 Ck+T+qXdZSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEzkkhUjw03tliptvvIUa7/r
 Meu1PpwJFtvDPnE2c/tMwZIDnOERuxkZLpSWin2R+vvF2CbwmELdr6OcV56uztJfqXw+VK54Np8
 WHwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With the commit "mptcp: pm: userspace: properly handle the ID0 case",
the initial ID0 address is present in the local addr list when the
connection has been created. Not to change the previous behaviour, but
also to have a similar behaviour than what is done with the in-kernel
PM, the initial ID0 address is not dumped with the rest.

All ID0 entries without a specific port are linked to the initial
address and port: they are not dumped either, even if they have been
(re-)created by the userspace daemon, e.g. with a new subflow using the
ID0, which was dumped before. Such entry can still be retrieved by
asking for the ID 0 explicitly.

Fixes: 34e74a5cf3b7 ("mptcp: implement mptcp_userspace_pm_dump_addr")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
The selftest dumping the ID0 is adapted in the next patch.
Not new, and not modified here: the Netlink specs don't mention that the
token can be used with a dump, adding it changes the generated policies.
v3:
 - use is_init_id0() helper, to check the port and not the flags
   (prev workaround, but doesn't work if modified later)
v5:
 - Moved after the patch adding the ID0 entry, for the bisection.
 - Clarify which ID0 entries are not dumped, and the "get". (Clashiko)
---
 net/mptcp/pm_userspace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 621e8d0f867d..786aacecfc82 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -681,7 +681,7 @@ int mptcp_userspace_pm_dump_addr(struct sk_buff *msg,
 	lock_sock(sk);
 	spin_lock_bh(&msk->pm.lock);
 	mptcp_for_each_userspace_pm_addr(msk, entry) {
-		if (test_bit(entry->addr.id, bitmap->map))
+		if (is_init_id0(entry) || test_bit(entry->addr.id, bitmap->map))
 			continue;
 
 		if (mptcp_pm_genl_fill_addr(msg, cb, entry) < 0)

-- 
2.55.0

