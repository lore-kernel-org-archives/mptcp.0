Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952471;
	b=VNXtcRD4BcZ/wo3+OpLKS9ipqw/YxCEV2tYIZhVz4dCj3bufgNVeVXcrYJVenVwhURs1
	 XdZ3s8G+ddOmnAWtacUtJCOjzWNALhcHsCQEnORQX+4be0u/0EkxcYcU5EfMEDuznbo3a
	 g9L6EGpVNAWb62CsiUzMeVc+oQpc7+8KRXrUvuJ9ni2miW6a9qeDD4Ki+ejkfhpCGADXi
	 +ZuDhlupJ+0UBEoH8+mqCcKvHulT80M4p8JaPZRuC1q/FDuA8wA53fxPTKHYhf4J2QTeu
	 qQaNQV1JDXvYofrEKzWiKsPLQOtV2OHutQSbmwuBxhVXjzvS8FnZQG9xkWMfS7mw2Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952471;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jSujFRjejsXtkaEEWIqAcxybkOFQSvX2B7MKT16GCOg=;
	b=O3x2FyXDFbC4GQhMf0UJw1DCT9z8WaRnY/xq5iR/txO4HpMb4Uy8hJCNWOGqgcsC2JA9
	 IuAQGSlXY0EAQDRBZBeN4WMDDeWFnHEMkcE/UMh5b5wmF83qikiAxwGe1l6xHC3XQlQO6
	 jbhEA0IKtITvzRKNnrefyY7pUEsBk/Z3M+BJ/Kf32BKCEPvpvxHbpcyZI1G7k0B/0FyvP
	 3Nn2Yqc4KYukDYOJ+KggG0p7dSayV6nL4+x2NfgDXuzu5ikDnVkXVzOATCWi/N6OlZqtW
	 bZ5ZAj+y2aVYXGcn38xaRvbAe1A12QmsQ3i4uthLcVTENdIn6W0tUuQQHE/DQi6WcfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qq0mfeph;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A621606A333
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qq0mfeph
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B56F21F000E4;
	Tue, 22 Dec 2026 15:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952471;
	bh=jSujFRjejsXtkaEEWIqAcxybkOFQSvX2B7MKT16GCOg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Qq0mfeph5CV8AnenkFcKPcV7jZE+Uuh7L3QyScdYL5wG7VZRZ4VL79FEW8cQ+HwDO
	 8ms0Nq3DAOOUB0efKuaHdT0exDKnyKUNr6pFG0Fh8xxL9mvd0N69YJ94dHQbBO9IMV
	 0Oj6XVSzsTnqnA4MmLmUWQoIrdqUQkU6T8CKiMl0oJzU4AU2zws1GIV3iDocjoIzYc
	 M/T0cZOOLU2SpquQJG165vCXeXTRL1yy/012QdCWuLkOUyoTGpNMGGeARyyMsFFUet
	 yZxQtXNkgrB0/6kauBjRcLTzzzUz/GH/pi217+WvNxXH5+JqrTdeMMVtcTyl59PWTg
	 tf0WNvZg56IAg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 16:13:10 +0100
Subject: [PATCH mptcp-next mptcp-net v8 09/16] mptcp: pm: userspace:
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
Message-Id: <20261222-mptcp-pm-userspace-id0-case-v8-9-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Gang Yan <yangang@kylinos.cn>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1888; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=DFgGIsWcwCzjYfPJaL7kXAphCfvxv+xuZ369Z+9XBwY=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1Jh9XiZz2zyjcb7oH97u8Crvzy6P3vxGNjrincefM/
 LfX91293lHKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjCRAi9Gho6JXybc25HyJW7q
 hZSpl+0/Zy6ssm2sZbqYtJSpgkPZ/R7D/6QLXMyGO6Z7tL98vXm6tMph9t7KT8n3F6ZPmflFtW5
 HCh8A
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
index 073d59d82263..8581b4acac7e 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -334,6 +334,8 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
 	}
 
 	list_del_rcu(&match->list);
+	if (!is_init_id0(match))
+		msk->pm.local_addr_used--;
 	spin_unlock_bh(&msk->pm.lock);
 
 	mptcp_userspace_pm_remove_addr_entry(msk, match);

-- 
2.55.0

