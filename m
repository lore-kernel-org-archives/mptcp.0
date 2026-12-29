Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546070;
	b=MiMnuy+kwLYea5+EDcpxKVD4D7q+gavfW7pjc0PThPoHCruXsM6u5ObpxmNmHLbRHvg+
	 EdfHQJ6iiaC9qy299Hr7I9QehuHjEK58HTjN3E5AwP/8xGCLu1/tlgb/GL71Ndq7UAlw8
	 TNhQ77SCH3SZ0HipISYV4bHl7L8i6fVxdTi11Ie/9K5yNE5PDDJzFyIdbnMY0slYCyY05
	 w4TktB/r6ZOLvBfsS6hnpdHoFEeDZR6t+6/PYq+lJ/tsmb/Zm7M/Y8EHdsQT46WdGQkDb
	 h8CTwUPCN1ds89GBtfHQyoIZGVp679U9+GD8MGQt2dYJ6bpxsNYi8JSsJGUT6DM/WhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546070;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=O7xsDPHLcLwYVb0ryBAfAd+XrbSiDuP4F4XFnZSyBoA=;
	b=SmjTfL0ZFXtdMuR756R7NpakcVbL5flrc3aBXUCcKj/s4onIqR/7I7pX6cimAN/Jfntq
	 OXM5YI84wFPIwuzxQ0NexVFUCRovSS2QKFn75HHdTM/P/NXxQ8eu4gU15EWSO9agCySV2
	 Z0/QO4l4dY0ArzipsvlJlfdwrW8ai+hb83+kfXzVYh4C8/Ilin5mEDPGQmRncEyeTPwqJ
	 LePUQua4Kg6RtQos2ZkrH9Lb4/Njb0AjyleY+YyUzmRtEkVXo54USgGks+oGWkRcr2q/s
	 Jg5t+21Q30z+5R0DrYUER9yg89tJSKR3EzDzZnTEyTV5QaP8THHCVCMS0lqQnz5EwXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a82NW9dI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B40606A330
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a82NW9dI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EC8C1F00AE7;
	Tue, 29 Dec 2026 12:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546070;
	bh=O7xsDPHLcLwYVb0ryBAfAd+XrbSiDuP4F4XFnZSyBoA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=a82NW9dIWuWjDmNEUHCRkJ9f73TNua0JUzp0zdqeHSVDXjEoQANQP94WyIvt/jPF6
	 +51bkctZJeIC5vzlfdthehw1/U9/5N5eFSJ6/ys7T35+k4heT0W8vgM2XCE2w/Q5ru
	 5J1+wjP9d9CUxSAxvJFWsnXwRO6NqWgkzyR8YLSzrqqA2enn7Y/BNVhYuEYxkjidK8
	 5ct0fhuOo/R7GNhC0KFNLV0XcQBluIjBNeXKiF+DNAiPNJotwQp0Bt/Z1KorQWlDru
	 baXAOL+tll+E8XgV+fQa2TAXP6hYcZuT0RdzDCYNJz2wfE58taxCDHqOo1MUA0ivvb
	 RdRCfcW/dXrjg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:06:11 +0100
Subject: [PATCH mptcp-net v10 06/19] mptcp: pm: userspace: no ID0 exception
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
Message-Id: <20261229-mptcp-pm-userspace-id0-case-v10-6-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8282; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=yXuOHv/HcQyO8JBDMEpDTfWTGKiOhre32iSC7gyOvt0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNF7VbLI3htLvhv1yYNzN13dOStXePLLrnlveleN6hH
 pkDtqX/O0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACZil8/IcPvHl1ey5xfdmp8T
 fvK4XUX0Jx0Hhb11j0PbpgUan3WRvc7IcNxn/7Hvx92XCSyUMdX4fMXBKcSxwJtJ/2Xqv7Tfs9U
 zeQA=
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
  announced, or is still used by a subflow.

- Without an ID0 entry, removing it is refused: if it could not be
  allocated, in memory pressure, or if the userspace daemon did not wait
  for the "created" event, and has already linked this address to
  another ID. This should be rare, and it only affects the linked
  connection.

Note that this patch depends on the one mentioned above, and on the two
other fixes for this list: "mptcp: pm: userspace: lookup: match port in
priority", and "mptcp: pm: userspace: ID0 is not part of
local_addr_used".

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
---
 net/mptcp/pm.c           |  6 ++++--
 net/mptcp/pm_userspace.c | 48 +++++++++---------------------------------------
 net/mptcp/protocol.h     |  2 +-
 3 files changed, 14 insertions(+), 42 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index 4e9a1a20c497..d435e5d66ab4 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -546,6 +546,7 @@ void mptcp_pm_new_connection(struct mptcp_sock *msk, const struct sock *ssk, int
 
 	WRITE_ONCE(pm->server_side, server_side);
 
+	/* Errors are fine: already added by the daemon, or no memory */
 	if (mptcp_pm_is_userspace(msk))
 		mptcp_pm_userspace_add_id0(msk, ssk);
 
@@ -1057,11 +1058,12 @@ int mptcp_pm_get_local_id(struct mptcp_sock *msk, struct sock_common *skc)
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
index 35bcbd2deef7..3d3fe88abf14 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -162,6 +162,7 @@ static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
 					   struct mptcp_pm_addr_entry *skc)
 {
 	struct mptcp_pm_addr_entry *entry;
+	struct mptcp_addr_info msk_local;
 	int id;
 
 	spin_lock_bh(&msk->pm.lock);
@@ -172,6 +173,12 @@ static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
 	if (id != -1)
 		return id;
 
+	/* Initial address used again after a removal: same ID, if still free */
+	mptcp_local_address((struct sock_common *)msk, &msk_local);
+	if (mptcp_addresses_equal(&msk_local, &skc->addr, false) &&
+	    !mptcp_pm_userspace_add_id0(msk, (struct sock *)msk))
+		return 0;
+
 	/* Same ID for all the subflows using this address */
 	skc->addr.port = 0;
 
@@ -276,37 +283,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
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
@@ -349,11 +325,6 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
 
 	sk = (struct sock *)msk;
 
-	if (id_val == 0) {
-		err = mptcp_userspace_pm_remove_id_zero_address(msk);
-		goto out;
-	}
-
 	lock_sock(sk);
 
 	spin_lock_bh(&msk->pm.lock);
@@ -728,15 +699,14 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_pm_addr_entry *addr,
 }
 
 /* Add the initial local address (ID0) to the local list: easier that way */
-void mptcp_pm_userspace_add_id0(struct mptcp_sock *msk, const struct sock *ssk)
+int mptcp_pm_userspace_add_id0(struct mptcp_sock *msk, const struct sock *ssk)
 {
 	struct mptcp_pm_addr_entry entry = { 0 };
 
 	mptcp_local_address((struct sock_common *)ssk, &entry.addr);
 	entry.addr.port = 0; /* msk port */
 
-	/* Errors are fine: already added by the daemon, or no memory */
-	mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
+	return mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
 }
 
 static struct mptcp_pm_ops mptcp_pm_userspace = {
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 305c8f8eaa08..d76720895684 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -1282,7 +1282,7 @@ void __init mptcp_pm_userspace_register(void);
 void __init mptcp_pm_nl_init(void);
 void mptcp_pm_worker(struct mptcp_sock *msk);
 void __mptcp_pm_kernel_worker(struct mptcp_sock *msk);
-void mptcp_pm_userspace_add_id0(struct mptcp_sock *msk, const struct sock *ssk);
+int mptcp_pm_userspace_add_id0(struct mptcp_sock *msk, const struct sock *ssk);
 u8 mptcp_pm_get_endp_signal_max(const struct mptcp_sock *msk);
 u8 mptcp_pm_get_endp_subflow_max(const struct mptcp_sock *msk);
 u8 mptcp_pm_get_endp_laminar_max(const struct mptcp_sock *msk);

-- 
2.55.0

