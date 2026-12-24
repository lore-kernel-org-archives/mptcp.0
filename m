Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110765;
	b=v4fM4RPJLZ/akw+fYmIw+frHuVKjMAsHf1xCTDFz8pVuR6neHlLprT1kihEMJau5Oe8n
	 4hBYVGBSILT/unX8sai9BcsG/qxW0lDgXi2trArnN0qUDmU8SiTaDPd37QYMTyfUThHmH
	 ksUAhPBPomSrJp5RRElgYqluaKb7zjFA0jOWm/omgZLI6QRhbiW4b2M9poaHRCelrgQM7
	 VVDN48jNSv8T9dfrDW3kq7axBQeeIUcEc5CpjDmHNTJLdKhCALoEMTH5Uij7fi1mlWjg0
	 NF8aqh8JGeaeqqdbCAdwpYvvceRmR+P+fUFvF7sBWBYWk2PyJovGvDTSqfsWbb0hYfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110765;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Qh4elmHnJ+L9ocnGjuj1PyJuCbYM8W2yjKXZuk8RqI8=;
	b=Mc3x1Pf2IkGRHATkqL4CiL0lfVCjCbmBUA+Xv+jpi3uVE0JeJxNRFfAC5wQZfip6V6uP
	 x4ySjSh70Q76oVIarPQdU3w6aT6QbpiDvK0jWfGzDSypkonIE1C6KZ1s/yhNZcjIT+KmM
	 aJEbRNpOda8TZ6Ntt50QvTR6yh+EcVQ9Gstsh0B4QzTKFZIluH5aQEsy/6HRE65T9Uznh
	 va7o9fdu4gv6cXyT0mnjYMllAQ+psljWSIWUleLdYSjfPvQzRBMcGcXh+/S8ZcBs9caVe
	 YgBmBqAFc/S9COXvvJDIFWGJXOUV9+Xfvd/peJ7iHzPRRmmnz4qxZbQyhcWnRkJpblA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQbe+gD1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6444A606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQbe+gD1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94A881F000DB;
	Thu, 24 Dec 2026 11:12:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110765;
	bh=Qh4elmHnJ+L9ocnGjuj1PyJuCbYM8W2yjKXZuk8RqI8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=OQbe+gD1nATpuR2DNYO112+ZLRewlQH+Gon8HKGoh5S7M1UcQMx3IVvt+t+ytNTXl
	 akiyCeoPdi/MvO6aHKfBEWsUJjY7oOhv3OJv7UUoNvDpaR6OlMWcGvmbtDjKrPuiGA
	 PASlF0xD8/6nIZhsY9ehAIVh2ezYJ2qYjxp0WWaKmzaGyockC9rHtM/s2n2qQBXcRL
	 Rn37FUzpzsV0OELMokwb956+y1szdQ2FbfIqhXTgiENu5Fq/qeVJhXFzsxQ+meMqR8
	 6RX8PIyA4/+Vpj/ZaYef+obpWm63sNRgUL+Y0OhGxJMgoND1Q/5JQD6wuHVrczAxE5
	 +BjTW+qFQs5nw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 24 Dec 2026 12:11:59 +0100
Subject: [PATCH mptcp-net v9 06/19] mptcp: pm: userspace: no ID0 exception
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
Message-Id: <20261224-mptcp-pm-userspace-id0-case-v9-6-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5948; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=EDs42wGa9Fuv4J9br1PIpYBFdjsJ+Wdop6zjmpETL/Q=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJ1/slsep+zriom1sK0oDPZ5b6W3L7SZ+n3fcRlNz7+p
 jp3yoWrHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABNhYmf471pilFzKl6XUz3Z3
 8vu1E+tmCm9qCHG3ySoT7OI+XPstiJHhECdD28TlfyIfmn6Zov9M9FxejfncG6Frwh7G7Lx6uoS
 BCQA=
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
  addresses, to be able to close this subflow later on.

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
still pending, i.e. without any active subflow. Rare, and only this
signal is missed.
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
---
 net/mptcp/pm.c           |  5 +++--
 net/mptcp/pm_userspace.c | 44 ++++++++------------------------------------
 2 files changed, 11 insertions(+), 38 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index 4e9a1a20c497..3ee5ee4edc9b 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -1057,11 +1057,12 @@ int mptcp_pm_get_local_id(struct mptcp_sock *msk, struct sock_common *skc)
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
index 35bcbd2deef7..e9b945f3d857 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -162,6 +162,7 @@ static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
 					   struct mptcp_pm_addr_entry *skc)
 {
 	struct mptcp_pm_addr_entry *entry;
+	struct mptcp_addr_info msk_local;
 	int id;
 
 	spin_lock_bh(&msk->pm.lock);
@@ -172,6 +173,13 @@ static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
 	if (id != -1)
 		return id;
 
+	/* Initial address used again after having been removed: same ID */
+	mptcp_local_address((struct sock_common *)msk, &msk_local);
+	if (mptcp_addresses_equal(&msk_local, &skc->addr, false)) {
+		mptcp_pm_userspace_add_id0(msk, (struct sock *)msk);
+		return 0;
+	}
+
 	/* Same ID for all the subflows using this address */
 	skc->addr.port = 0;
 
@@ -276,37 +284,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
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
@@ -349,11 +326,6 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
 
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

