Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943353;
	b=II2qGjjFm+slc0OGVn1gY9bVLY307GX1KMOjNoeAlhd7/z0+yWm+xikwMNl0U/kcmQ4k
	 mtdFA14N4pJoObdooz1oMQjN4uUx0W/6745ZR6xH2bTx4YicoNRwwXuA5mXrs7Vteu95R
	 59Hx9mxQBSRIJetitZwPB5thexxgpjvcN5rwh6k0jU9dKYsKf5WuYcXMrbbOGQe3LlTDS
	 qG3c6dIeK663NXRYJw8PWLEvAQfTnBUxmuTw/3K+WExftkOyhH+kTJj50cKDzLAXXJxB1
	 4+bay5jlSWCd3i8Ycvnk95IcCDfvR+NvTUy+5AHG8J1QAAnSDYr26nSNkEiW9JdAF8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943353;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NPloMWAwknQUA8Bs5gEt5UbYewg1VQuC0t8tDcxDVTk=;
	b=BBtDrqZH0cTj0olzImMEiIUDn7zFa6aAAHF/csfxAkucJSAZNrdIwYjn1VeTs+negCUj
	 MBnAk2jH1wzATtj7ioeabOz11sYrKvQGEruyFmczTXxrtJ8EQmmfv4ukOGg6H1b2IJsIQ
	 7EGWfbtwaRbkPMHhhhbfaHxHL57IT7SO6LkNvvFiB1YskNVwHVWMpyuWUUmOm0LjoJCsY
	 hhhT5OgyOdduLABGYNCrI93gvlBo1MgCPxA+wgMiO6wmwFP1OJTYV73amL3NDYxbcoND/
	 LKQwKvgaerDWXmdR56VNeP5UEWXgGr65u69/q7nYe3OE8pM/oyVNv7gcmPtEelYv10w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DByk7oUK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF250606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 12:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DByk7oUK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5BAB1F000DC;
	Tue, 22 Dec 2026 12:42:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943353;
	bh=NPloMWAwknQUA8Bs5gEt5UbYewg1VQuC0t8tDcxDVTk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DByk7oUKMovVa2MldC6yLO6988u/WBT42XJlc0nFwhKqeP5yOSvGklNTivTXxEMVY
	 MKUhZ2fhttuAdlaBkC0uYNS8wBmfn7QFsRNi1udq5AVSZSou9vvn5d02dEkkq/5bv5
	 OEns2dsQyCVJtQ04uPeqQzEXOosRGDXvlYo+KN5Z6EQqLWL6r5ACUcFDi1tjZx7Me4
	 DMKJJsIyH0Q3L3oiajJl4Vgc7/Ra3GI2HbFTAUBwKcv2I+a6Xy+Fa1WotyRsIE7pMk
	 leHexrCTxX1nFmJJlzUrhJB1/SXfjZwsu7JVOesg7toffXMu3cUh0bQbZNgzd9Faxx
	 zvY9f/sAyAhwA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 13:41:40 +0100
Subject: [PATCH mptcp-net 13/13] mptcp: pm: userspace: cap extra_subflows
 on Netlink subflow creation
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
Message-Id: <20261222-mptcp-cmason-fixes-extract1-v1-13-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Quanye Yang <quanyeyang@proton.me>, Tao Cui <cuitao@kylinos.cn>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2630; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=2rihNR14N1Zi0EALvV4QK+1lrc/OgqnxdOqco7TlAcA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1CrT0jtYUG1Qa2J+IzHtnVWWqdn+no3fRHPU5T6UYl
 xbvKTbtKGVhEONikBVTZJFui8yf+byKt8TLzwJmDisTyBAGLk4BmIjtG4b/Wcc0jqz41Pji2N85
 NUZ/g1kO+LJ2ce+P1tRbuOG5nLL/BIb/BV4unluvXcxRYv2bs+5AwQHL/S8P6S73XjFXfLFOUMZ
 2ZgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Quanye Yang <quanyeyang@proton.me>

mptcp_pm_nl_subflow_create_doit() also increments the u8 extra_subflows
counter without any limit: a client with CAP_NET_ADMIN can create more
than 255 extra subflows via Netlink and wrap the counter back to 0,
with the same effects as the MP_JOIN path now bounded separately:
the underflow guards warn on the next subflow close, and
mptcpi_subflows_total reported to userspace is corrupted.

Refuse the subflow creation with -ENOSPC once the counter has reached
U8_MAX, and clean up the local address entry in that case as well.

The same error path is followed after
mptcp_userspace_pm_append_new_local_addr, which should probably not
delete the local address unconditionally, but this is a pre-existing
issue that will be addressed separately.

This issue has been reproduced by creating 256 subflows, then by
destroying one of them, via Netlink:

  pm->extra_subflows == 0
  WARNING: net/mptcp/pm.c:673 at mptcp_pm_subflow_check_next+0x125/0x130, CPU#2: pm_nl_ctl/728

Fixes: e99c1ca89071 ("mptcp: pm: add WARN_ON_ONCE guards on extra_subflows underflow")
Link: https://lore.kernel.org/all/20260902-mptcp-pm-extra-subflows-v1-1-68540a866e5a@proton.me/
Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/629
Signed-off-by: Quanye Yang <quanyeyang@proton.me>
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Since v4: new, from https://patch.msgid.link/20260904051150.1196427-4-cui.tao@linux.dev
    same Fixes tag as for the MP_JOIN path: before, the counter was only
    wrapping. Commit msg: how the issue has been reproduced.
---
 net/mptcp/pm_userspace.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index f723a134356f..9d179d0d2211 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -427,6 +427,12 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	local.ifindex = entry.ifindex;
 
 	spin_lock_bh(&msk->pm.lock);
+	if (msk->pm.extra_subflows == U8_MAX) {
+		spin_unlock_bh(&msk->pm.lock);
+		GENL_SET_ERR_MSG(info, "too many extra subflows");
+		err = -ENOSPC;
+		goto delete_addr;
+	}
 	msk->pm.extra_subflows++;
 	spin_unlock_bh(&msk->pm.lock);
 
@@ -437,6 +443,7 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	if (err) {
 		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
 
+delete_addr:
 		spin_lock_bh(&msk->pm.lock);
 		mptcp_userspace_pm_delete_local_addr(msk, &entry);
 		spin_unlock_bh(&msk->pm.lock);

-- 
2.55.0

