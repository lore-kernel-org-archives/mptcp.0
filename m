Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851155;
	b=vQKDaAmGskdmw0zmfeIo7goFzmMNOlxD2CmGHgtOIhdaYQv21i3defAdVW8vPEXKxHRt
	 5SYUjv0epPKzRGTzp0jTYdOwfNBVYRhZ+qR3CF6quKgIvPvImdf3KBTn5Q+bkuyPdScUD
	 Q5p6ZCzvw9s8NUd+Xg81JMgf4KQE/6x+4x2JcKt+JLTsIqn5tRft7l7b5WND0dQCM2665
	 cRIsekAFYGWGfRJRhXrtfU33wTk3cJHugGW/Uox717SKnQY+epAjwzWTvui3zEsz/eMAi
	 aECl4WPjp9ria98wLURi4c7UEAfvl5v9/fgpWsYFrZCvA2okEFR3GKm6bht0ZT9OJwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851155;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XPEpXDtlrXhOTBjBCUB/vRxEzhx9C+AsWhGzgvnETs8=;
	b=JiuJiBoVLzoc6jDybsVDlYEvv8VzrrAdmlo6emlL34mNCTtzDYNcCDMhXkl5s9vA73v7
	 yeVVZDvT9BkRUw8SAHEcQDxf5Dma2DCYFg+ukLlH7ziQ1tHkExT7pqr4DwBWIfyCq9JAe
	 VTXWWF5dRFu0UA3+Of+Xtm8jbhGgklM4peCosjuoOnN/Jotq3IdpU8+CCWQcaPHTkpuWf
	 CmQNf+xlj194kK/b5kPEkOeYERJ0HlLJVTMJ9PHFj0DwaFHnrqVbn5+l6j7FprTqTlidz
	 TwwlHEQvSaIRErt92J9jCsG0bz0rPT8ugYBOkxkwdNyy82WvSsq0SWRvfm/q/njE+og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBWFE4wU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25418606A68E
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBWFE4wU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 907C71F000D9;
	Mon, 21 Dec 2026 11:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851155;
	bh=XPEpXDtlrXhOTBjBCUB/vRxEzhx9C+AsWhGzgvnETs8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZBWFE4wU5sXPu3p1w2p2/k2hXk6d0ENCxu2lD3WE5W29/VtXR540vdEv3WO/7Oxjk
	 LptaElsXbbYhS39CL3jp4DuvyEqBfR/XKUDDwWT8NUqd/zMLIvb7qNzD77L3FVyTQE
	 +3rfBv5k5iix00glvSucw7eIMBS+XfR9apEk4bFLxh1bJDw5yItIkPdGrlP2pYzc0o
	 mwOT26Q6KhbuAyl8MRH7qTmvTijDt9N2BPsahQmZ/aYnMOKey5qQaT7nea+yksgdsH
	 PZcW2u0jWerZmzGOex0wl/7PrV1/5FKggzwZmaJrbHGZyJCpH9pjTPeQP+dO2i3tXX
	 UbEWt43K9E/Sg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 12:05:28 +0100
Subject: [PATCH mptcp-next mptcp-net v7 10/15] mptcp: pm: userspace: keep
 known addr on connect error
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
Message-Id: <20261221-mptcp-pm-userspace-id0-case-v7-10-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4321; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=6ymWZbnqXn+1Ry7FR7JimDsIF5EZjh9ef7+mfb99BE0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI1OVhbLO+9u8C7aWVolXRscIbtkUi/zpjYnJuX6/J1+
 1tfNW7tKGVhEONikBVTZJFui8yf+byKt8TLzwJmDisTyBAGLk4BmMj+CEaG/c9WN7DMnqSx/tLK
 d42dq6W/Z7U/VTM/FWvcZLz0fOSSCkaGHRtqT19+xXPI90v8ntY5pdzfNDzvnnHl53Z8/De4uvg
 xHwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When a new subflow cannot be created, the entry linked to its local
address was always removed from the list, even if it was already there
before: this address could have been announced, or be used by another
subflow. After that, it is no longer possible to remove it, and to send
a RM_ADDR to the other peer. MPTCP_PM_CMD_REMOVE then fails with:

  netlink error -22 (Invalid argument)

Only remove the entry if it has been added for this new subflow. In this
case, the entry still has to be removed: the other peer doesn't know
this address ID, and the userspace daemon can use it again with another
address.

This issue was found by an AI code review agent (Clashiko), and can be
reproduced by creating a second subflow from the same address, but to an
unreachable one.

Fixes: 24430f8bf516 ("mptcp: add address into userspace pm list")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
An ID0 entry added here, i.e. after a RM_ADDR, is still kept after an
error: until the ID0 exception is dropped in a following patch.
Not handled, and not new: in theory, an MP_JOIN received for this
address could use the new ID just before the error. But the other peer
would have to pick, at this precise moment, an address that is not
announced.
v6: new, Geliang's patch was no longer removing new entries after an
    error. (Clashiko)
---
 net/mptcp/pm_userspace.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 55e9a835beb4..0abf85835771 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -53,7 +53,7 @@ mptcp_userspace_pm_lookup_addr(struct mptcp_sock *msk,
 
 static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
 						    struct mptcp_pm_addr_entry *entry,
-						    bool needs_id)
+						    bool needs_id, bool *is_new)
 {
 	DECLARE_BITMAP(id_bitmap, MPTCP_PM_MAX_ADDR_ID + 1);
 	struct sock *sk = (struct sock *)msk;
@@ -108,6 +108,8 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
 		/* The initial ID0 is not counted, like with the in-kernel PM */
 		if (!is_init_id0(e))
 			msk->pm.local_addr_used++;
+		if (is_new)
+			*is_new = true;
 		ret = e->addr.id;
 	} else if (addr_match && id_match) {
 		ret = entry->addr.id;
@@ -177,7 +179,7 @@ static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
 	if (skc->addr.port == msk_sport)
 		skc->addr.port = 0;
 
-	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true);
+	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true, NULL);
 }
 
 static bool mptcp_pm_userspace_get_priority(struct mptcp_sock *msk,
@@ -247,7 +249,8 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
 		goto announce_err;
 	}
 
-	err = mptcp_userspace_pm_append_new_local_addr(msk, &addr_val, false);
+	err = mptcp_userspace_pm_append_new_local_addr(msk, &addr_val, false,
+						       NULL);
 	if (err < 0) {
 		NL_SET_ERR_MSG_ATTR(info->extack, addr,
 				    "did not match address and id");
@@ -357,6 +360,7 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	struct nlattr *raddr, *laddr;
 	struct mptcp_pm_local local;
 	struct mptcp_sock *msk;
+	bool is_new = false;
 	int err = -EINVAL;
 	struct sock *sk;
 
@@ -401,7 +405,8 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	if (!entry.addr.id)
 		entry.addr.port = 0;
 
-	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
+	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false,
+						       &is_new);
 	if (err < 0) {
 		NL_SET_ERR_MSG_ATTR(info->extack, laddr,
 				    "did not match address and id");
@@ -419,9 +424,11 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	if (err) {
 		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
 
-		spin_lock_bh(&msk->pm.lock);
-		mptcp_userspace_pm_delete_local_addr(msk, &entry);
-		spin_unlock_bh(&msk->pm.lock);
+		if (is_new) {
+			spin_lock_bh(&msk->pm.lock);
+			mptcp_userspace_pm_delete_local_addr(msk, &entry);
+			spin_unlock_bh(&msk->pm.lock);
+		}
 	}
 
  create_err:

-- 
2.55.0

