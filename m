Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110771;
	b=L1lkRjXVjBOS1ztmBLSX7AHMvsu3PeCG1HTm14FOyRUdF4uUFBiSSDRty79Gn3hPdjTd
	 lry2ID3Fxtne+8PcWx8nPT6DGwFw/LoKh8IKP82yKO6pBifopTJawYNSd5SlsedDxqgDo
	 HcWwjBKFdmd+vy9lfg6DVEfCooS9VJ004EC8M/ohfZ1oB59OmMjTOMpBKEHYP45Iui/gF
	 42VVQ74v0Cdtc2EZQ0XstQ1zhso0VRXqI8A0rHmjPiQ68P3bJdbNb01IoL/NvI3am9mN3
	 7JEOnFy0mFg89sPQNWvOir6ZQSIWGyiD+g1BJUUvX0z39uBv1UDzxsQGRcqcbPs1hwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110771;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tMUPNjSp5O6e6PW70myZnBRy2DpdJluGWK9rsHXE7Mg=;
	b=poBHIzR5alB94iC3Q9+OtizinCyORJACfKH/R19TOJZlU+QXPeJ1CgXMGN6QaVHS/xi3
	 ahNdUMsZ9rmLN9xLnJPz8VzLKOFuyhtNVDqwCJ/EwrV8LNTJG3/+sLoX6cQ4NxBB2i5Xp
	 aIA3iFAGRyQafBCs2F7xpJsfZS23XB2Ek1oOGgHZhw+tbUV8RaLyfpF6QXsYo1rE1rAKP
	 DkYu2+0N0y31oUWCPSpJOLJAiCHtqPli6tRVOVrp1NCUqFZQwZT0xMQB14QRB2QTxznT6
	 aIk8RgiLisqgNc7kcArbORXVDRRCbcTr1FLhqAJwj+/4i5CmYYawJzq/xs4glDJui7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHUEBXvw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C185606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHUEBXvw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77BE81F000DB;
	Thu, 24 Dec 2026 11:12:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110770;
	bh=tMUPNjSp5O6e6PW70myZnBRy2DpdJluGWK9rsHXE7Mg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LHUEBXvwZg4vcKFR3Lb8PETPbWH5lAj59nng0grISRlxa5XkK2HW2YMYl0tvEzkYE
	 cSHKk5G2YQS5DWtEGpI7l1hhiRptoE34OYVKXCOROHH7jVeq6wZAzu9LLFqqWGpwU/
	 A3ysvm1qqFyDiRzuxospyK8dTeWs/eHlPYcV4F0oLJev0qK38BXYtchem6a9WSa+6f
	 MGhPPukGycS5G996A1fVjjV96iRMr0tUymLRt8yuTqWl/h4uj2mvlnTk/3OxRJg9sg
	 9q8v+9kH0A5ZBJ915czJS4RjOlUo5f+8OQV+yzJ6hO+o+vGYHg0YtvHHzvt7ia6ETj
	 JwJF3MHUGJJyQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 24 Dec 2026 12:12:06 +0100
Subject: [PATCH mptcp-next mptcp-net v9 13/19] mptcp: pm: userspace: keep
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
Message-Id: <20261224-mptcp-pm-userspace-id0-case-v9-13-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4931; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=C6ZZxKKG9XNkPS3QRxk2Hf36eWzsSv+ODn5klMm1nbE=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJ1/ik23+XycbnXcCb0IbvPjIKC0klVaYFWtm+C0np3f
 T/rMfdzRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwERY/jIyPJa8+W2h6Gy2U1Z9
 MZJXU59OPia8QrdWY73when2Ox/0WjMy7L3mKKhUz3tF6kPKiSeT7m8Wc745+/B/v2WrN7hH7dr
 8nRkA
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
index 93a3b017e762..b54593d0f193 100644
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
@@ -183,7 +185,7 @@ static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
 	/* Same ID for all the subflows using this address */
 	skc->addr.port = 0;
 
-	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true);
+	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true, NULL);
 }
 
 static bool mptcp_pm_userspace_get_priority(struct mptcp_sock *msk,
@@ -283,7 +285,8 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
 		goto announce_err;
 	}
 
-	err = mptcp_userspace_pm_append_new_local_addr(msk, &addr_val, false);
+	err = mptcp_userspace_pm_append_new_local_addr(msk, &addr_val, false,
+						       NULL);
 	if (err < 0) {
 		NL_SET_ERR_MSG_ATTR(info->extack, addr,
 				    "did not match address and id");
@@ -396,6 +399,7 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	struct nlattr *raddr, *laddr;
 	struct mptcp_pm_local local;
 	struct mptcp_sock *msk;
+	bool is_new = false;
 	int err = -EINVAL;
 	struct sock *sk;
 
@@ -445,7 +449,8 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 		goto create_err;
 	}
 
-	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
+	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false,
+						       &is_new);
 	if (err < 0) {
 		NL_SET_ERR_MSG_ATTR(info->extack, laddr,
 				    "did not match address and id");
@@ -460,9 +465,11 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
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
@@ -750,7 +757,7 @@ void mptcp_pm_userspace_add_id0(struct mptcp_sock *msk, const struct sock *ssk)
 	entry.addr.port = 0; /* msk port */
 
 	/* Errors are fine: already added by the daemon, or no memory */
-	mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
+	mptcp_userspace_pm_append_new_local_addr(msk, &entry, false, NULL);
 }
 
 static struct mptcp_pm_ops mptcp_pm_userspace = {

-- 
2.55.0

