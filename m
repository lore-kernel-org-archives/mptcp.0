Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421203;
	b=qaLCKvOk6ZQ72FOp67URXLUG9RCUvN6wslylHBbDujtr4qqAyq++RGXFou2IeC94iDMa
	 fPtZBcCl9ko4jgjpfsYqYPQMfreAYyDzje1hn5nwmGoXtR6INx9gYkG0V6qDjhmXWzG2G
	 PojqejE6vy2A7fWbhcE65fZJaICPuGM1zaRsgBX9XpvOq0gLNGmgp64p5fDvQDajw7Pld
	 qYbBYR+krPUW3zi9mqH5CIKNcx+U8+b25H1dRkyzrD/pq2OXa8MMja2SMqUGfa9ZLNViU
	 NU0gpONu87sRQgZ1Cjkod3PJFwqF4djNdcH2R6cXNwYusI++EntjCHt9hk1vfaJT08w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421203;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2obOYtJoyX4aXvTgCB3yJEFiCLLlOLiRt8NKBINZvgc=;
	b=XPMLgcRDwISwom7xVOMoavu2sxb3uKLxvpDGCSDi19/xFIjSDV9R77IKfO3FdKHSS8CM
	 FCrdQjSqqmfqXaMH4lH/zKtgsBRRt4U+rVYo6L7qdB9UT3iYLP70ahob4hD5QmLlYHxC0
	 amoz1vxIYrWhaydVqPb/XpKiCfAJeZLjRkFjna5aJPvbZJqH/chnvLUTLl3Yc6LTSPOMH
	 OFVFwZqwO8DrBBjjor7dxJzmggaM3jSYx4zF7/lgnaaGGDTMHFa8I5++/K7lSz/Yopmdi
	 JnxQJoMnbC/p6bjixZgNeQZxn8CR7qDXz6TMOiuvUOVPBx7gfKkW2NjqloEuEys1otw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GovkEsrX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBB1606A31D
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GovkEsrX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 885D21F01562;
	Wed, 16 Dec 2026 11:40:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421203;
	bh=2obOYtJoyX4aXvTgCB3yJEFiCLLlOLiRt8NKBINZvgc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GovkEsrX/oBFAbdzqP9K1nnsRjUP8n5fW43uhw86pdFwn7X5CwKGenwLz+ddFoYs4
	 VQ1egakVfMNOx5QWrw0Tw6HziJtt0EcUGH7sGiffmDgzKfASDioF4sDGEvTHxJXfR8
	 mBTO9d2HSvdD3MJZ92RANHhd7wrBbs5+IFq0wYG3yFCTIKxVT7OCtrtFzaXyQMkK5G
	 2CDGsZTuywTejDO6FJrpEGKpmfUIdnoyMlW7NjYNICF2vuro3wpQByAILzjhOdTmm1
	 eATV1hrgFMHWmEf4E6Wnma+AyzrKPhuUgwdUfAHcZtm5SVwrBeujtdfwjDG3DJrmAe
	 cmnjBETuLri8g==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 16 Dec 2026 12:39:44 +0100
Subject: [PATCH mptcp-net v5 06/12] mptcp: pm: userspace: no ID0 exception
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
Message-Id: <20261216-mptcp-pm-userspace-id0-case-v5-6-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2246; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=78tdXf1AG1PBLdjR5gCWr1j+njWMfe9wtzh0xL4WdWg=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVKjqNJLmaGQ9d+/zx7TztxFuckvO2Oa+Zsq1G6YZXY
 evPTXMmdJSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEzE8CnDP+P7b1/sMbP2YLn6
 QHW6R2W2TvP9A6pf1ixsWlP0NvV+x0tGho7AnDJOBhm1rpLKZ7NXNGiUmy8xuNMdon8pa2Wg+JH
 X3AA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With the commit "mptcp: pm: userspace: properly handle the ID0 case",
the initial ID0 address is present in the local addr list when the
connection has been created.

Then, no need to have an exception to delete ID0, this can be done like
with other IDs.

Note that this patch depends on the one mentioned above.

Fixes: 84c531f54ad9 ("mptcp: userspace pm send RM_ADDR for ID 0")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
sashiko: check the next patches before pointing at existing issues.
Not handled: no ID0 entry when its allocation failed, in memory pressure:
rare, and only for this connection.
v5:
 - Name the patch it depends on. (Clashiko)
 - Moved before "allow announcing ID0 addr", for the bisection. (Clashiko)
---
 net/mptcp/pm_userspace.c | 36 ------------------------------------
 1 file changed, 36 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 4811de67b3b1..caaba143f8e4 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -278,37 +278,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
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
@@ -351,11 +320,6 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
 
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

