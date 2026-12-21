Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851154;
	b=4GK6JWIE9UvoDid157V6rQbNeZ8aozrIM4BnsGq7QBB2MagqwFSbBDdIfQAT3Dq0iQdl
	 4pszqJQd5wdq1n+QPfZW/X6RoOfGEtvyYZ0yyiNiZRaA6WAqLh5ETulrR3NFvCv3/G9oj
	 u2Z+4ZNdZOmgkJ8cM0318oD0OQCcWOLpcqfdTzuwoKooWefontduWDxpLtIUsHYAFPxiL
	 3irdN1hq4wAeB6haAioI9nAyPaIWuJEdr3vkjBHuQyQRZmyCvM6j4V5dVanVlcTtc10Ju
	 wulYhMY+vp5QXC2MxuEK37tJCecyvOac3B+i4LkC2WgSEaSw7VFeDVploa1NFA5/CAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851154;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+kqAd6HlmPDaJ4y9+drI37Bdb41hf39SnOAnplFeFu8=;
	b=F47HoYJCPWJTL7FLJHA6xpYK2iot54M+3Q7EytT0L4rE/9SIB+TO6c1AkFRfSTOVX+0p
	 1yTSWAdhatOUnRh6QpsFhQpkSm9zRTYih8ILKCmlulHmSlTBtOHngYdA2ocEaqm5hob3y
	 6+BSGVrxQNXHV10Q+1u5TsdTFhYZtheiPrPORhFFQtra8LLfPfICDTjs/FNkyKSauSa8s
	 ObKQY37Jr59eDhjtv+LcyP+lgJRE7tXzeXSbezSuD6y+qoxSCx5KjiWx20GNzouEQcw0T
	 flvKFrp3DRJfNpw4WkvrjdPF8LtpIWNt4O75GHMepBqcbCmLHszKXpuHJlKFPiIJazQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EZon/sD3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52124606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZon/sD3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9780B1F000E4;
	Mon, 21 Dec 2026 11:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851154;
	bh=+kqAd6HlmPDaJ4y9+drI37Bdb41hf39SnOAnplFeFu8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EZon/sD3P7kskPDxtZU0MwZYt+lSXf15JkMwEF2ys0nzy9kCbUbwt4HFHrgU+dppk
	 BD5qcAOj6HjYOKdDlaYRJCMLhpXAFNNCdk/wg6ca3nKAb6tK1e9H8gS9X36/nwagMP
	 q6QjIG50F8wBhbVwZVHbJDqZMB6oC0CTVD3yUeOqaYimGivBQnJkEZcWBIhg13DGK3
	 9+rnGeWmyN48Fd5bETF7dpziRB2GR1vWXYliAVMh11qlaTIyVapP+otWeAKMdnornQ
	 5pub8uBLP5f0I8RgM9eXSiE9ExFKia/x9ZeJ9Z7o3dgrgzNRQA4/5CLck3GcnS+dS3
	 GGlDZ0FRR9+kQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 12:05:27 +0100
Subject: [PATCH mptcp-next mptcp-net v7 09/15] mptcp: pm: userspace:
 decrement local_addr_used when remove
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
Message-Id: <20261221-mptcp-pm-userspace-id0-case-v7-9-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Gang Yan <yangang@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1888; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=jazu9NkDRJD8FuUFlJ0+4qDEesimJsOzg20pUJMP6nQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI1OVjaOD92ahkdUGeYsvWAW1IKo35onXP69NdPK1OPq
 PRX6h3uKGVhEONikBVTZJFui8yf+byKt8TLzwJmDisTyBAGLk4BmEj/R4b/dYfsSk4faL8dGKY8
 yf2qksyi0AX+qQ+W1BelLDetmrrageGvQKHsdt6LblxmJxKqvRTutvWXLp7pcO3LUVWt7cc/Jsf
 wAAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Gang Yan <yangang@kylinos.cn>

mptcp_userspace_pm_append_new_local_addr() increments the PM's
local_addr_used counter when a new local address is appended, and
mptcp_userspace_pm_delete_local_addr() decrements it when an entry is
removed via the subflow destroy path. The MPTCP_PM_CMD_REMOVE handler,
however, only unlinks the matching entry from the list, without touching
the counter: it is then never decremented when userspace removes an
address by its ID.

Decrement it when unlinking the entry, so the counter stays in sync with
the actual number of entries left in the list, except for the initial
ID0 entry, which is not counted.

Note that this patch depends on "mptcp: pm: userspace: properly handle
the ID0 case", "mptcp: pm: userspace: ID0 is not part of
local_addr_used", and "mptcp: pm: userspace: no ID0 exception for
RM_ADDR".

Fixes: 77e4b94a3de6 ("mptcp: update userspace pm infos")
Signed-off-by: Gang Yan <yangang@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v6: new, Gang's patch from
    https://patch.msgid.link/20260723-localaddr-v1-1-ce84b865594a@kylinos.cn
    with an exception for the initial ID0 entry, and the commit message
    adapted. It was part of Geliang's patch. (Clashiko)
v7: name the patches it depends on. (Clashiko)
---
 net/mptcp/pm_userspace.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index d7fe6b15fcf6..55e9a835beb4 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -325,6 +325,8 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
 	}
 
 	list_del_rcu(&match->list);
+	if (!is_init_id0(match))
+		msk->pm.local_addr_used--;
 	spin_unlock_bh(&msk->pm.lock);
 
 	mptcp_userspace_pm_remove_addr_entry(msk, match);

-- 
2.55.0

