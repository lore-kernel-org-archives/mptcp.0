Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656602;
	b=FGy/kKOxuTT6HoZfz6/1yv0x+u+ow7/ITdHWRqx55Z47LyC+tdHe6fUpohzn32x3JKNk
	 pn7p92n/4zpYPceJsmSEsDdIys8H2wTYxAeOOLZXaohXhbC/i5+dqidEdgmFWD0bq75+z
	 KzMTHCvSfTsIr2+dBIEMZQZ5wATKyNH5ekpNkoKH4OneQOcbXuG6UuNRPbTQGCwWCTR4x
	 82eRMOi6AEa+atqAaUEj3KJQ03EcYNmQF8krbZNy4onz6CsyRkvi3iC6BEHakpkTkGcgf
	 wkPJ18RDMkmZfReLzn+10uVxelBezh5uWcNOvtgj5TKa8izs5syzTyP4yjgCZewZI+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656602;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TGixzZ7c+jTBtuB2UlnxHCcg+m9NqBc4heFYTL1cmFk=;
	b=F68tOmG1mjrHmhHW6saUBlOXRsNs6Dn0YfCjriyJmgsETdMcLfn+4B/KqnBeyEE/iBxo
	 4jH6YrBEfruW7THKMhGN/lD/GHq5YQYX9jux0NcU6gNrq84m9Q3PI94FiFJ+oIaQ6Nl9K
	 jgF+Z9zMc6/G2hHaI3ttiB1Ay0PxvDV3+vQq5TNNRolXlkxtS2pQ7YNneS+bZhZ7SOzBg
	 9dQvZifIu5KlcY4YmSLJWZ+/JJRlnw897Lgsd5CSRjlKXbq1RmuAQW64Eojo+lNUkQsPL
	 jZemlwXglFo1CGpLD48cy4t9lPhwRft4Bts+DGzj9l94bWC7zMMYPnMwdSALummhpFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hl+rew5j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E192606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hl+rew5j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B04811F000DB;
	Wed, 30 Dec 2026 18:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656602;
	bh=TGixzZ7c+jTBtuB2UlnxHCcg+m9NqBc4heFYTL1cmFk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hl+rew5jTSi7i5JbqR/QKaxVsXoIIrSc3uvZc7Ey1zDT1UZ3+IF25ltmtBhmskwp8
	 fvluvRHeDupd7/ZjDPnNdiEzHMi0PvIpd2elE7Kn58wNpzqdmvfjpnYKDXdEmkxwlW
	 j0KS+7lG2mA2n9Q41M4YbcNMhrCGH0FT0jAYhgcH84BxaMe4aQnulCibeBn779zgnJ
	 7sYz7WZRUTqKI15geBRuZpptqqEvNsMXRAriqThj26iJsHczOJ99ONeW1sHujiRGDQ
	 QkVB5foS6G00t3GRicmL19IhEaChOstmDRoWuaVvr/dQzbIKPqv8E19Im7DYyTYK3j
	 z91YK2sp+AnZA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:49:40 +0100
Subject: [PATCH mptcp-net v11 07/21] mptcp: pm: userspace: no ID0 exception
 for RM_ADDR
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
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-7-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7113; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=mk5pj0lttfCg18R+7ujp79Ok4DrV7XwLHlgTUkHJOis=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNgzw/Xo+9XxGpvtDjrnXvZ3vJLA7+5ZG/QlzNGG+d2
 qJSctuxo5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCLrFjMyHNi9olPQu4xL4Mbd
 Bg+BBc2GXfkzLvAeffg5lPf4Z545Kgy/mLRDNh/Y3/PuhMXnvoI5yzo9N35OVGEtvvtM69nMmfm
 yjAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With the commit "mptcp: pm: userspace: properly handle the ID0 case",
the initial ID0 address is present in the local addr list when the
connection has been created.

Then, no need to have an exception to delete ID0, this can be done like
with other IDs.

What matters is now this ID0 entry, and no longer having a subflow with
this ID:

- Once removed, the ID0 cannot be removed again, except if it has been
  added back in between by the userspace daemon, or because a new
  subflow is using the initial address, e.g. one created by the other
  peer. The entry has to be added back in this case, like with the other
  addresses, to be able to close this subflow later on. If the ID0 has
  been linked to another address in the meantime, the initial one gets a
  new ID: they should not share the same one.

- The next subflows using the initial address now take the ID from the
  list, like with the other addresses. It is not the ID 0 if the
  userspace daemon has added this address back with another ID, or has
  announced it with a specific port and another ID: these subflows can
  then be closed as well, by removing this ID.

- Without any subflow using the ID0, removing it is no longer refused.
  Like with other IDs, a RM_ADDR is only sent if the address has been
  announced, or is still used by a subflow. Then, if this RM_ADDR is
  dropped because a previous one is still pending, the removal can no
  longer be tried again.

- Without an ID0 entry, removing it is refused: if it could not be
  allocated, in memory pressure, or if the userspace daemon did not wait
  for the "created" event, and has already linked this address to
  another ID. This should be rare, and it only affects the linked
  connection.

Note that this patch depends on the one mentioned above, on "mptcp: pm:
ignore closed subflows when removing addr", and on the two other fixes
for this list: "mptcp: pm: userspace: lookup: match port in priority",
and "mptcp: pm: userspace: ID0 is not part of local_addr_used".

Fixes: 84c531f54ad9 ("mptcp: userspace pm send RM_ADDR for ID 0")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
sashiko: check the next patches before pointing at existing issues.
Not handled: once the ID0 entry has been removed, the daemon can still
add one with any address (0.0.0.0): no RM_ADDR would be sent for it.
Same as with the other IDs: the RM_ADDR is dropped if a previous one is
still pending, e.g. without any active subflow, or after an ADD_ADDR not
sent yet. Rare, and only this signal is missed.
Same as with the other addresses: the entry is added when receiving the
SYN, even if this MP_JOIN is not accepted later on, and a subflow being
created by the other peer when its ID is removed is not closed.
Not new, but easier to reproduce: removing the initial address and port,
if announced with another ID, but not accepted by a client using the
in-kernel PM, triggers a warning there. Any peer can already do that,
fixed by "mptcp: pm: kernel: no warn on unexpected RM_ADDR", sent soon.
v5:
 - Name the patch it depends on. (Clashiko)
 - Moved before "allow announcing ID0 addr", for the bisection. (Clashiko)
v6: describe the case of a missing ID0 entry. (Clashiko, Sashiko)
v7: describe the other differences. (Clashiko)
v9: add the ID0 entry back when a new subflow is using the initial
    address, or use the new ID of this address, if any. (Clashiko)
v10: don't use the ID0 for the initial address if it is now linked to
     another one. (Clashiko, Sashiko)
v11:
 - Same lock to look at the list, and to add the ID0 entry back, with
   only one allocation. (Clashiko, Sashiko)
 - Commit message: mention that the removal can no longer be tried again
   after a dropped RM_ADDR. (Clashiko)
 - Note (Clashiko): the ID of the initial subflow is not always 0 if a
   socket is reused with another source address: fixed by "mptcp: keep
   ID 0 for a reused initial subflow", sent soon.
 - Note (Clashiko): in theory, an MP_JOIN received at the same time as a
   disconnect could add an entry for the next connection.
---
 net/mptcp/pm.c           |  5 +++--
 net/mptcp/pm_userspace.c | 47 +++++++++--------------------------------------
 2 files changed, 12 insertions(+), 40 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index e67fe5d9b63e..7eddf0c2d744 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -1059,11 +1059,12 @@ int mptcp_pm_get_local_id(struct mptcp_sock *msk, struct sock_common *skc)
 		return -1;
 
 	/* The 0 ID mapping is defined by the first subflow, copied into the msk
-	 * addr
+	 * addr. With the userspace PM, it is in the list of local addresses.
 	 */
 	mptcp_local_address((struct sock_common *)msk, &msk_local);
 	mptcp_local_address((struct sock_common *)skc, &skc_local.addr);
-	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false))
+	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false) &&
+	    !mptcp_pm_is_userspace(msk))
 		return 0;
 
 	skc_local.addr.id = 0;
diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 959b53a90b5a..150fe25810b5 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -93,8 +93,15 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
 		unsigned int id;
 
 		if (!entry->addr.id && needs_id) {
-			id = find_next_zero_bit(id_bitmap,
-						MPTCP_PM_MAX_ADDR_ID + 1, 1);
+			struct mptcp_addr_info msk_local;
+
+			/* ID 0: only for the initial address, if still free */
+			mptcp_local_address((struct sock_common *)msk, &msk_local);
+			if (!mptcp_addresses_equal(&msk_local, &entry->addr, false))
+				__set_bit(0, id_bitmap);
+
+			id = find_first_zero_bit(id_bitmap,
+						 MPTCP_PM_MAX_ADDR_ID + 1);
 			if (id > MPTCP_PM_MAX_ADDR_ID) {
 				ret = -ENOSPC;
 				goto append_err;
@@ -271,37 +278,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
 	return err;
 }
 
-static int mptcp_userspace_pm_remove_id_zero_address(struct mptcp_sock *msk)
-{
-	struct mptcp_rm_list list = { .nr = 0 };
-	struct mptcp_subflow_context *subflow;
-	struct sock *sk = (struct sock *)msk;
-	bool has_id_0 = false;
-	int err = -EINVAL;
-
-	lock_sock(sk);
-	mptcp_for_each_subflow(msk, subflow) {
-		if (READ_ONCE(subflow->local_id) == 0) {
-			has_id_0 = true;
-			break;
-		}
-	}
-	if (!has_id_0)
-		goto remove_err;
-
-	list.ids[list.nr++] = 0;
-
-	spin_lock_bh(&msk->pm.lock);
-	mptcp_pm_remove_addr(msk, &list);
-	spin_unlock_bh(&msk->pm.lock);
-
-	err = 0;
-
-remove_err:
-	release_sock(sk);
-	return err;
-}
-
 static void
 mptcp_userspace_pm_remove_addr_entry(struct mptcp_sock *msk,
 				     struct mptcp_pm_addr_entry *entry)
@@ -344,11 +320,6 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
 
 	sk = (struct sock *)msk;
 
-	if (id_val == 0) {
-		err = mptcp_userspace_pm_remove_id_zero_address(msk);
-		goto out;
-	}
-
 	lock_sock(sk);
 
 	spin_lock_bh(&msk->pm.lock);

-- 
2.55.0

