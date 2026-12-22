Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952469;
	b=DXN1EhZ9CGGrtPAbkoERO8ed6w5JtWl6gJ4Trtst3oM5cKYblp6d7SBKH8Uho6PRUHTM
	 lsA6OtnyBEdE0Y2VZ7heNKBkvlUOS7TZWArDSBBMy7tCf5zH7gbdQitQb4cVqR323d2Q9
	 mSq+l9SZvRO2t+0B4DLWUFtJAHFRbjXmgFrD+FyEcANH1QWDPsZp70epYq34qHQ/eCJq0
	 7M93YG5COQq2NucECPZyK7q4inWE4GVSeAGQTgh7xamocLhY1wWhSagZqX6wN7ZL6RRYr
	 bk+xhqoVXdlNLPByxQRkADNyjcPx9HBrXG2pzEDXICyOYqZKuoGCmrQ0WgB7Rhga0/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952469;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8EeB1lDftqUYdkJCZXcKdq4GU0GhZbISjKXRVBJwyiw=;
	b=ny7qzX7gdHbK6tmJUV2/GDvsODr16MuxD/LIZEZWUIlsJwawO7NeG7x0bcxgL5hpgTz8
	 tXNYNxiQW0sFrpxrqvZKNb8GaDl0DbqfW9MDCmUfiQaBrhbsrEsySTRwTGs4zVezeIyhs
	 3GwubcddekjJuv9Uj2BnzDRZahWO+sWFYOgXtLugVeT+pVPBgxs4bUFw9l/2YP0nyr9jO
	 tCFk7WOAKgz4RwVHt4XZSmQn/2Reo1Fs9Gw1nLlrz1FX6M0O7q+EHNfeLwP5JEn15JpFg
	 W+Unmcur7CMzGat7Eb3c3XNLO4oBzFtbUTwl5yxmB3VWD+Gt4GH0cDDTNIDWoJ+p9TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDsRdDff;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E98B606A339
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDsRdDff
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 476A01F008B3;
	Tue, 22 Dec 2026 15:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952468;
	bh=8EeB1lDftqUYdkJCZXcKdq4GU0GhZbISjKXRVBJwyiw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aDsRdDffJCvNY930qwcnpQUs1RcbacfC8/PnTOVM24GhO/f4AxSdXimVuw8WLgR1W
	 xg2GmWmUjR1EfQO3rETAcha94TWE4KSUkIJsmgiGrgC+ui7XlmZfZ5b+JFPIYJUuBx
	 bL5SNFXvqPm0J/dkaOsdyXuwMx21iV1lYWH7ZCv9oS4nUB6SoDPx4A+QFEyPaP6GBx
	 pxNdc2sKi3CFO+RokUYymqSCWKIBMQvsA2VQsp4DGJeIvKfX2pyItG13T1kT8UHtFD
	 EocAjUVWrVFM3ojQnujSayjgOretPqzzu/LLpZNdw9XZqR930l2PaaboAp/0mNx71q
	 QYreA5bQwa2qQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 16:13:07 +0100
Subject: [PATCH mptcp-net v8 06/16] mptcp: pm: userspace: no ID0 exception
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
Message-Id: <20261222-mptcp-pm-userspace-id0-case-v8-6-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2808; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=mJ/cE33OLfy3ZyUXBsxmVmBUUEAprUHOrf3gTojTXq0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1Jh+bpb77z6m2p5O58puK/R1UFz60/rzS84D+4ocSt
 1b1r1O+1VHKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjCR7FaG/+45cUKHbqhmudYU
 vrQP/3njvvvx7Mp9VkU/bwYkKMWbtTL8s/vCUL+A8WBg1vMmGZ8J/zf8372I+YT8tKXv1/xvlD7
 Ryg8A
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
  added back by the userspace daemon in between.

- Without any subflow using the ID0, removing it is no longer refused.
  Like with other IDs, a RM_ADDR is only sent if the address has been
  announced, or is still used by a subflow.

- If the ID0 entry could not be allocated, in memory pressure, removing
  it is refused. This should be rare, and it only affects the linked
  connection.

Note that this patch depends on the one mentioned above.

Fixes: 84c531f54ad9 ("mptcp: userspace pm send RM_ADDR for ID 0")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
sashiko: check the next patches before pointing at existing issues.
v5:
 - Name the patch it depends on. (Clashiko)
 - Moved before "allow announcing ID0 addr", for the bisection. (Clashiko)
v6: describe the case of a missing ID0 entry. (Clashiko, Sashiko)
v7: describe the other differences. (Clashiko)
---
 net/mptcp/pm_userspace.c | 36 ------------------------------------
 1 file changed, 36 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index fd460e7385c4..b2f36daf1616 100644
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

