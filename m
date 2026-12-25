Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201499;
	b=IzyKYER6QFflccFBRLIgg20ISokiM5LY3srHm34WO8cIhEndgcy8ioDpPMKJ1lBahGzN
	 TQJ9IN2YFcmwbxDU55DmUEypaQce4pE9RXLlwlq8ZtlFWslEWhUUFEoXi5QTcbaP4fgvE
	 KSgfFazdKQf/GL/OCtRCAtEVofkqG/ChpvOHFZ5Oj79MwKXSXTKDE2R4hb/BvVqwPOrvH
	 Y8jI9TSU2x0BxKV1SLORc1FaKDbGYKGLlLGWe5CzvxmUcdtUrzOoueJ/Zbgqb1cLXHq5V
	 DcNSYaPPeZygZv0uVfW++Sdr5+g4nyA4WRLg9uVbuxrJOZEROG7MaWNiKZhOY8WTwKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201499;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZwWmDSN3jX2LrYQlDrb+J2toKzmjJgUqGJjj8w08KWY=;
	b=4BsJU8w0UnPT0n29ug1FAzlzDrDgoFo44PTTybv7e482UKLveRVF5RokaflKlmZkpa2F
	 mNiaHz8eN1kCoYhN5UJek/XbcmpAXKEskIZE0LjSw04plDFoGDALY8QzadzCYovjYm6p9
	 R75SW5SMjS1WRanajqY3/JTZ7kLLoki6DewITfzevRGhD0fUDRnfuUq12tVs42Bjo2TB/
	 TnkP2Chmfh3NNRHo2qyovGUvZ2ai46VOOTszIeucccg4ges8Sp5BwBWHkGNrWvYrPcvE+
	 Uob/p6BVhmZAQjof/OShVxtbCu3LYdVdNXg+mrhpD0IHVIkTM3SP5X63e5K0acrWUnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XO+MXnYg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99973606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XO+MXnYg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8653E1F000DA;
	Fri, 25 Dec 2026 12:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201499;
	bh=ZwWmDSN3jX2LrYQlDrb+J2toKzmjJgUqGJjj8w08KWY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XO+MXnYgtxb/Nxbl/RifjhEXU7ZSXtOb+ydoS3PXYl39CoJm/AxURxMDqVCEiqdUR
	 tFLk90AF6RYa19/uMlLcgO5JEr1PZsbGDxR62HtGLnl8HQSE0oJoZzoKZBHri4VLBK
	 2ONZt1CczaFOVvaIUV7LLJPOEDiNzLYxBPPk0K1b0b5goVMR6F4OkNAmrx8ILzcus5
	 nG+2MiShUj8HPDJnqxARUQLHVxIL+jgmQSyZCvyL9FdeoodFKY2cz9pvF1rpXBG9tO
	 xbxNcuSQ3VXXtmLwML5jA28l2FxX6TQGzuFTvj7thii08HSkV81cs8Zw3r4yy5QE+Q
	 Ch0WI6JXb3yrA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 25 Dec 2026 13:22:20 +0100
Subject: [PATCH mptcp-net v3 16/19] mptcp: pm: userspace: cap
 extra_subflows on Netlink subflow creation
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
Message-Id: <20261225-mptcp-cmason-fixes-extract1-v3-16-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Quanye Yang <quanyeyang@proton.me>, Tao Cui <cuitao@kylinos.cn>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3909; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=gkJZm0RJmanS9gTc0p1tfO2Bc3La776UyCh8tUB/kcA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLL1EjrSfgik5Yaev9L4UuJG3Lcp9xZ8mL1JZG3G2S0hC
 /vufGEL7yhlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZiIUhAjQ9++i/0Pl0m/y5H0
 vlNn767zOe/hD/MrAn+WzVzbfH13iREjw5+Iihl5Dg6iT5b/ayx7uO/qwllbnv00XbIqWSn2+0m
 NKawA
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
the same limit as for the MP_JOINs. This is done before adding the local
address: it might already be known, e.g. used by other subflows, and it
should then not be removed when refusing the creation.

This address is still removed when the connect fails, which should
probably not be done unconditionally either, but this is a pre-existing
issue that will be addressed separately.

This issue has been reproduced by creating 256 subflows, then by
destroying one of them, via Netlink, without the previous commits:

  pm->extra_subflows == 0
  WARNING: net/mptcp/pm.c:673 at mptcp_pm_subflow_check_next+0x125/0x130, CPU#2: pm_nl_ctl/728

Fixes: e99c1ca89071 ("mptcp: pm: add WARN_ON_ONCE guards on extra_subflows underflow")
Link: https://lore.kernel.org/all/20260902-mptcp-pm-extra-subflows-v1-1-68540a866e5a@proton.me/
Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/629
Signed-off-by: Quanye Yang <quanyeyang@proton.me>
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v2: use the new limit from the MP_JOIN path, and check it
    before adding the local address, not to remove a known one, nor
    another one with a different port. (Clashiko, Sashiko)
Since v4: new, from https://patch.msgid.link/20260904051150.1196427-4-cui.tao@linux.dev
    same Fixes tag as for the MP_JOIN path: before, the counter was only
    wrapping. Commit msg: how the issue has been reproduced.

Note (Clashiko): the issue with the address removed when the connect
fails, and a similar wrap of local_addr_used, are fixed by patches 5, 11
and 13 from this other series:
https://patch.msgid.link/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org
---
 net/mptcp/pm_userspace.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 597261238d67..ca501078ace7 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -415,26 +415,31 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 		goto create_err;
 	}
 
+	lock_sock(sk);
+
+	spin_lock_bh(&msk->pm.lock);
+	if (msk->pm.extra_subflows >= MPTCP_PM_MAX_EXTRA_SUBFLOWS) {
+		spin_unlock_bh(&msk->pm.lock);
+		GENL_SET_ERR_MSG(info, "too many extra subflows");
+		err = -ENOSPC;
+		goto release_sock;
+	}
+	msk->pm.extra_subflows++;
+	spin_unlock_bh(&msk->pm.lock);
+
 	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
 	if (err < 0) {
+		mptcp_pm_close_subflow(msk);
 		NL_SET_ERR_MSG_ATTR(info->extack, laddr,
 				    "did not match address and id");
-		goto create_err;
+		goto release_sock;
 	}
 
 	local.addr = entry.addr;
 	local.flags = entry.flags;
 	local.ifindex = entry.ifindex;
 
-	lock_sock(sk);
-
-	spin_lock_bh(&msk->pm.lock);
-	msk->pm.extra_subflows++;
-	spin_unlock_bh(&msk->pm.lock);
-
 	err = __mptcp_subflow_connect(sk, &local, &addr_r);
-	release_sock(sk);
-
 	if (err) {
 		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
 
@@ -443,6 +448,9 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 		spin_unlock_bh(&msk->pm.lock);
 	}
 
+release_sock:
+	release_sock(sk);
+
  create_err:
 	sock_put(sk);
 	return err;

-- 
2.55.0

