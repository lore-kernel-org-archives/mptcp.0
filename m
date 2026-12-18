Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616786;
	b=sAFhVqxzI6sUTtZzHhVdIbuKCaz2AWoDK8fWykegPfjypaUhM8HkJbpVoSZswdkIGtK6
	 EDs65LA/rMaqWXZToeUVSS7SpfrnBb6lXknvt0e1zNaaff6ePQ+baEbbZgNwxG369c0GX
	 nVHhPacxyi3YWd+tT5TNcOynC4kHzEm/o1S76fSdxcRUQt32eEd6m0NAxp908pl00LNtM
	 uKxXhh6+/0/KrTcYheNlwk0D2Jqztpcs6g7LNdQio+ZUb0GtA6X9PJGAFKEbo/ilEv1xc
	 UVttKlsu1yyZNNYXBnHcR2Q/Bu4XhW3UTk7cVzcjiS6Qdw9zm/ajAwbNXj54jQp+seA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616786;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FhAuJ7Y7hiMXpNKwHvNi0Md6CmHmCxLESvgn6UKLjCg=;
	b=Nrb0p7iS4V2Vv5imyZ5LUAA0/azzbKyUU+tI/ZPTVK+Zt+zBs9GZj8Nat8GDbOmQsm1R
	 yK/FoEx6NyVunRHSe2KTYVfCtgA6bawy/edWI+lu+7LWG8vk5FUsEZaC/IMPW//5TFLFD
	 VToIL3bk/BjFHYSAZz0HksLKmTnN0qqenIwTmQPUmNtdFmS7wD3aqXkQ5/F+PhAmoMQha
	 XjmAsUIjC7sKkGw6C23iC/fs2oTtm+5ONA47pw54c77KYs8UqZ/iAeYeVJFAUnTb8NYmb
	 0SHwN0wVPimN1mFY57QeJTDTcw4Bu7e6Dy201cmLkWx6EpYzhEdA7jzGSFndx+dYdfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6Yjouve;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ABC4606A32D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 17:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6Yjouve
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6B7F1F000D9;
	Fri, 18 Dec 2026 17:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616786;
	bh=FhAuJ7Y7hiMXpNKwHvNi0Md6CmHmCxLESvgn6UKLjCg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=P6Yjouveg+1MRJAZ7W21k7WkB9fmwkRixgOJYuGzAhMqYnkohKWf9BkxYwzORfFdU
	 RS9YTLaBQZ+nQ646BeeZhrzIjM5vlFD1RqOYwqi1sAMkK4bZjJI2xo+VYy347zS/Tf
	 TXgclyrjZyfmK6FUlc0Gdyykqmc1TaP+1fBpq6Gp0jGTNKdPXdVjKd+Vqx+8DyXGeC
	 pcfnbF8nOfY4jgHnkawCOX4wWq8enhqK0BFaE9+/mI4SgCTXLXV6YNG/UKj9E02b/w
	 buk8PgxsCQv7fFW0aGvYqFlPzTDvCTecVybVyiiP7XVbum8qVUyxFpOvIUJsI5baaP
	 VsVwls27wMyGg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 18 Dec 2026 18:58:23 +0100
Subject: [PATCH mptcp-next mptcp-net v6 10/15] mptcp: pm: userspace: keep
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
Message-Id: <20261218-mptcp-pm-userspace-id0-case-v6-10-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4102; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=BzEyXcu0DxG2LD6cCg414M2EOfg4Fi7sYbuhSoSUcYk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJVS5pdCsue7sk8urVPUcFs1/0Ag45n7okeC7ZJ5qm9n
 C3VO+FDRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwETOyjAyrDmYUXy2f4PMggtT
 uy3O+i4ODpFoTHFjX23Y1qP0JF6qjZFhSt1bz54zWfVeq0w92E23qVreY122W1E3b+/u3r8hCSG
 MAA==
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
v6: new, Geliang's patch was no longer removing new entries after an
    error. (Clashiko)
---
 net/mptcp/pm_userspace.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 4be69069339f..a12ccdaee1cc 100644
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

