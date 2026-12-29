Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546076;
	b=Z9Elz6+c0KjMbbT20iGbJsDUUGzqIsMXRcSDnbxMtPa8tYefWvlKlFk69HDgedsqui44
	 bLoeefLdetxQ3cnEVzJDO6I5IjTyG2gq5cl08yeNSBRM9HTMgIsuV36ZFfqEi5N8v48xc
	 YSRhDbnNUeo1GzjtlWpl7Madcjfu9FOKzJY/iuOIQYG+TJtW7MNDtmsk3D8EURyYRcK34
	 VhmakQ+0tqI3HL5T+eO7k0Cq//Dl345vSCWCHWLK+1YJwy8BbWfaE1aZtSKBaiPLyfEYJ
	 BuZoZVvYAzimabbRMvC7X73hxzjA9IyRVi3SSmCffi1uySJyasf0/EWIMwQCFl9pD2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546076;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iGFeEstKJ52WMQpVjR4Q13OrRQZ3HaKvaEZh+NpqXbo=;
	b=anBGroHrnZHO3eJM6Tw/Ix3vGm6oU5Z4PlTr7hUQeyGSaUq6d2AFDoDan/OPXRijUE+L
	 jFZ0mp+GAaGwdm+3wkZ/WWkv0BhYDNk2T7rQl30wHpn+oaEZuWah9Wu7Q3QjhEVh1rtmG
	 2T1oxzKTDm8szYrh9bhC+2Az0qLB2apPO6XwS2BAMiDUz7HZmmJsrXVCd2t/dJ5HHfp7k
	 IHxZT2Wa2DL+WRTXLUt8zVBUOeraZZsge90acWfkiXwHvQuht1YsKaj8dUn87w30XdvqV
	 gH2SRnufqB14sX+0eHE3nUFArRsRxdkN6ZZbfo2gxcF4HBYAKx6oP4+UmeAYTkpqTIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gj+1fs/x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF3CD606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gj+1fs/x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B0151F000D9;
	Tue, 29 Dec 2026 12:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546076;
	bh=iGFeEstKJ52WMQpVjR4Q13OrRQZ3HaKvaEZh+NpqXbo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gj+1fs/xkeHqmiAvoo55eZPIQlMKSZXU8dCWls05boQCA8EKchG2cc9dpq0gPtrsm
	 3TU2im/VCa7fad8fWSZhbMrSyWP35mIJpbBrK0vveqA0PYsZskrIgalGxfUQuUW0Wo
	 bawAeYhTnIQnw9KmimHEjTBvqlrt1s2LeESSq9gvzazRBhl8ZdPVP1tRDZqxrfSffk
	 f/qLTygpiG9j9xk+p8RCvvWfTdkBhDrck//2b6UnlfqS2VJTl7H84hERN2x66Kf/iZ
	 H8roc/b9J/BatVBwpqA3zmiPkjw6VzZXcUbTFjc4z2qZpFJTNt+AFPpN9M+1XZZK5L
	 pg7EK/OthPYfg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:06:18 +0100
Subject: [PATCH mptcp-next mptcp-net v10 13/19] mptcp: pm: userspace: keep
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
Message-Id: <20261229-mptcp-pm-userspace-id0-case-v10-13-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4940; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=JAisBv+7XKW6VAVt79Ny7PVypdOO9+F6Q3uOkPP73rg=;
 b=kA0DAAoWfCLwwvNHCpcByyZiAGszooyhNhjs/rq7k6xW3Vg7zxKmuM5lRSZ9XeTV1TvN2Ui4B
 oh1BAAWCgAdFiEEG4ZZb5nneg10Sk44fCLwwvNHCpcFAmszoowACgkQfCLwwvNHCpeO8gEAr/6T
 kkQZGR5qwVdvgvw6iJjAbzETQeHtS8nvmYoKbO4BAMmvi970xQGrfCar3wxKpGKhjxHggvlZ4kr
 zlBluEFkB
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
---
 net/mptcp/pm_userspace.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index ae7227a254d4..825ea9a28353 100644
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
@@ -182,7 +184,7 @@ static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
 	/* Same ID for all the subflows using this address */
 	skc->addr.port = 0;
 
-	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true);
+	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true, NULL);
 }
 
 static bool mptcp_pm_userspace_get_priority(struct mptcp_sock *msk,
@@ -282,7 +284,8 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
 		goto announce_err;
 	}
 
-	err = mptcp_userspace_pm_append_new_local_addr(msk, &addr_val, false);
+	err = mptcp_userspace_pm_append_new_local_addr(msk, &addr_val, false,
+						       NULL);
 	if (err < 0) {
 		NL_SET_ERR_MSG_ATTR(info->extack, addr,
 				    "did not match address and id");
@@ -395,6 +398,7 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	struct nlattr *raddr, *laddr;
 	struct mptcp_pm_local local;
 	struct mptcp_sock *msk;
+	bool is_new = false;
 	int err = -EINVAL;
 	struct sock *sk;
 
@@ -444,7 +448,8 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 		goto create_err;
 	}
 
-	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
+	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false,
+						       &is_new);
 	if (err < 0) {
 		NL_SET_ERR_MSG_ATTR(info->extack, laddr,
 				    "did not match address and id");
@@ -459,9 +464,11 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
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
@@ -754,7 +761,7 @@ int mptcp_pm_userspace_add_id0(struct mptcp_sock *msk, const struct sock *ssk)
 	mptcp_local_address((struct sock_common *)ssk, &entry.addr);
 	entry.addr.port = 0; /* msk port */
 
-	return mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
+	return mptcp_userspace_pm_append_new_local_addr(msk, &entry, false, NULL);
 }
 
 static struct mptcp_pm_ops mptcp_pm_userspace = {

-- 
2.55.0

