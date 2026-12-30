Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656609;
	b=hXAJIrfqWfNk3Daf6kjsAMZpQJGaOLgDWqk2z1ZQW7CnIn33uNo9AmhAPrgIJlro/MkG
	 BkAQ9y43mtJWXmwOZmHVBhThD5mRVGY8vigD3feD0lRD1jxlT4uplGNbbM6Jy9Rgr+fQ7
	 l2xLMzpbUMmlqLCb2xN5r+JH2Wyg2zzgsZZzvgyiXI1QKgS0OyFS9XhJvJIkNTLfUtV8x
	 OZHBlUp6xlZrlhkCq9VHW0fc6GXEys0rT6Nnl3i9QAZiGmnAB+XfGivJpqd8hWFw9T2ik
	 ZXn2B1mFDrQi54EpZmGy8+4IHZUFPwxooKhvEcq9GzxO8RAnDZj5lHQdWgPKQEa7ADw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656609;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zS8Fgr0CjQWonrgqKj0L/8nnobqZoD+gO4go7SYjVJI=;
	b=nXWNaMQ0Ix8vc0yudMgYymPZYqMisIhKvxsHn/7gko+Ywg0ipn5DflnsEH7QghA9cXnx
	 XWVRPML8by4XFwlnahXMWy3tAH6hSMOJ+hw4wK49mQho04Wz78UGtkaH0tsUXM5q5vBg1
	 HFZeVurr5U5dxIIcnvulTiQtkufgYZ1rmVdFOP5Kinyn2Bw0wTky84oVn9eeG8VoFTvQM
	 p7mIBycQgOlhfUH0C2xt9/zpB+cd57pwhBIhC1RrvuROpJLPPRfGtCYuThr9wJ0WRmYG6
	 oxkxFbltuyHuKBWraJJuUOnnbO9Gd1zffZCpGOx/OsSrO/Wu/+tXVCXPrpSo0pEjjSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsEkV9un;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCDE606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsEkV9un
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 619D61F000DD;
	Wed, 30 Dec 2026 18:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656608;
	bh=zS8Fgr0CjQWonrgqKj0L/8nnobqZoD+gO4go7SYjVJI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FsEkV9unXup/LBgsZqeFsckqA++TiIlW+f9HeZ32KR9i7JJwxXh/PWIuFcNz0ae3D
	 VwkY4y/J5dHc67oWDMenO4s+atqDsFl3zzx12oDx8/qWPSqLa6t2ln6k8tPu1RwBwE
	 W19+Y0zq3QjoBUQQIWnwcw+Y35wRY4Hoa53gXogqzxtxl6TZUaUaYRUzwDs0jNvhjR
	 DSCqt7WbngQGsbYBqPSGNZ992vQBTA1V4lukkpoN8sFxCsereFFwBSqVgWZW0xp9j1
	 oo2GAqdqoRKcIRY3Da275Xsp8S953gbugitVyOtPqKAYrH3g2E+Eu7cMzmpU4gAAh/
	 DQBhjzxM/cT7w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:49:48 +0100
Subject: [PATCH mptcp-next mptcp-net v11 15/21] mptcp: pm: userspace: keep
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
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-15-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5017; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=vD5qMN1NZPiKaKd5wGALhuCWyGAmbDmJWfj4dCg6MJQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNg/zPz2nsjfNjn+D47HhOg4y4yQzTFaoXxT9wqVl+e
 l3BsXhVRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwE1uYvjDxXdD7fv+K3a1LudW
 Lyj9eHmK+XX32nrn4BNyZz/ZhHi8YPhfuez//rjbwfIa894t5H21on6qn47xo4ZofUElVYdG0Sp
 OAA==
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When a new subflow cannot be created, the entry linked to its local
address was removed from the list, even if it was already there before:
this address could have been announced, or be used by another subflow.
After that, it is no longer possible to remove it, and to send a RM_ADDR
to the other peer. MPTCP_PM_CMD_REMOVE then fails with:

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
Not handled, and not new: when using any address (0.0.0.0), the entry of
the address picked by the route is kept after an error, e.g. in memory
pressure.
v6: new, Geliang's patch was no longer removing new entries after an
    error. (Clashiko)
v9: adapted to the changes in the previous patches.
v11: rebased.
---
 net/mptcp/pm_userspace.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index bdfc75d71430..23f99046f5aa 100644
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
@@ -124,6 +124,8 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
 		/* The initial ID0 is not counted, like with the in-kernel PM */
 		if (!is_init_id0(e))
 			msk->pm.local_addr_used++;
+		if (is_new)
+			*is_new = true;
 		ret = e->addr.id;
 	} else if (addr_match && id_match) {
 		ret = entry->addr.id;
@@ -177,7 +179,7 @@ mptcp_userspace_pm_lookup_addr_by_id(struct mptcp_sock *msk, unsigned int id)
 static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
 					   struct mptcp_pm_addr_entry *skc)
 {
-	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true);
+	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true, NULL);
 }
 
 static bool mptcp_pm_userspace_get_priority(struct mptcp_sock *msk,
@@ -277,7 +279,8 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
 		goto announce_err;
 	}
 
-	err = mptcp_userspace_pm_append_new_local_addr(msk, &addr_val, false);
+	err = mptcp_userspace_pm_append_new_local_addr(msk, &addr_val, false,
+						       NULL);
 	if (err < 0) {
 		NL_SET_ERR_MSG_ATTR(info->extack, addr,
 				    "did not match address and id");
@@ -390,6 +393,7 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	struct nlattr *raddr, *laddr;
 	struct mptcp_pm_local local;
 	struct mptcp_sock *msk;
+	bool is_new = false;
 	int err = -EINVAL;
 	struct sock *sk;
 
@@ -449,7 +453,8 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	msk->pm.extra_subflows++;
 	spin_unlock_bh(&msk->pm.lock);
 
-	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
+	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false,
+						       &is_new);
 	if (err < 0) {
 		mptcp_pm_close_subflow(msk);
 		NL_SET_ERR_MSG_ATTR(info->extack, laddr,
@@ -461,9 +466,11 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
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
 
 release_sock:
@@ -757,7 +764,7 @@ void mptcp_pm_userspace_add_id0(struct mptcp_sock *msk, const struct sock *ssk)
 	entry.addr.port = 0; /* msk port */
 
 	/* Errors are fine: already added by the daemon, or no memory */
-	mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
+	mptcp_userspace_pm_append_new_local_addr(msk, &entry, false, NULL);
 }
 
 static struct mptcp_pm_ops mptcp_pm_userspace = {

-- 
2.55.0

