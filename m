Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797725757;
	b=QHVZfd/PIbbn9pkA2NV032pfuCJ5ja3SzNpxkDT97ytEjnDg5dgT2J5j1bN2ifnzjodY
	 iF7XEv2cMd8FFT/cKR1EZRsgavqa/JQXW6f/EBK+Cf5Lo3r5e5pUxxsomW9Dnxf+r24yj
	 T1SUQtOJf/La2CE1MIwyKVl9GXfqmzsJUBBl4O/TcFXI9y2StHL85Sgj8RqxPx7pbXGwr
	 d2M0eLxFKbpUpdqFAEz+vNTkrVzzgsWr48fIl8pkgK77iRJwUdsPqABb6fSomWhkN+tcR
	 oMxEvYW/MBtEmyicxn1Em7hug99H8kU6Mm7yw+YNULMbV2D/E/h0GYw4XxufsYrwDlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797725757;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sVLtI8JvEamRsB+LLpfRBhF/Y5ZTA1SXkafcDv7bEqk=;
	b=cbtH6B+iC54GD5JFo5VIrfycuFhB/X8YwpO9q9aJc7QkS9tG6IWFwdRGEXCbrwlkckIC
	 U5TGBI3IN0uFmcdESS1B4Tf0P/EwVQKJbM/XmmI/thGmMVHjiPwPvLUdRDu5fGfA3Z5J9
	 iwjytxQopcqOENXOw1z343mQ8pVOXMbgSuA8nTYPZVjfcpka4woyV2kmGiW21D19Tt9Ha
	 pPKDruU6KEC+XQzto+8TPEPI1iQ26gS1YZlxNr/UN8nDOlz7KQ3mTEz1mDKEfYsDCRltv
	 /tbPF8KbDsqz5VJ0alwN5dwBTQ9S3/+mNZ/OZkezNrbRscPrdrF2+4TKKyldHMA2zRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ic3lgB9A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B05606A32F
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 00:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ic3lgB9A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16F781F000E4
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 00:15:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797725757;
	bh=sVLtI8JvEamRsB+LLpfRBhF/Y5ZTA1SXkafcDv7bEqk=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=ic3lgB9ALkXHXpLKrkbjpXLGdW8PbBelBDGWkeZqvpmpBxgUQpTAz11hsAOajzmdf
	 RflOxFUQpOVbr0a0K8RNoze7+pSbYTV8gko/Oqf4MYXVa5bMUV6F72lIMulTMAJVoK
	 gOYy+ONgkEFgCve6wt30SfCalYyw4u6maC1cjvDh2Y8Z9U6mf9MfONgMWOZTM6ClDL
	 K3L7JQ0iGU0Qarm3JjdVc3wgK76VtGMOJYGAThbFp15bqmhdlB18WoPTh8Wng8QFZ3
	 yUODOhIV4W9RqJvOSrCLWNYwAd7nn1g29Q3rAoW0bMwykSNp3YZAhbIxsLEkJLWLhy
	 kxsP3WHUAvFTQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH v17 2/6] mptcp: remove redundant orig_offset in carve_data_frag
Date: Sun, 20 Dec 2026 08:15:24 +0800
Message-ID: <55ceee4bd01d39c4bc417aee24f4032eb47912fd.1797725557.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797725557.git.geliang@kernel.org>
References: <cover.1797725557.git.geliang@kernel.org>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Geliang Tang <tanggeliang@kylinos.cn>

mptcp_carve_data_frag() already receives struct page_frag via its 'pfrag'
parameter, making the separate 'orig_offset' parameter redundant since it
merely duplicates pfrag->offset.

Simplify the function signature by removing this unnecessary parameter
and directly accessing the offset from struct pfrag internally.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index fbc0b1700206..99ac6a61284e 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1312,9 +1312,9 @@ static bool mptcp_page_frag_refill(struct sock *sk, struct page_frag *pfrag)
 }
 
 static struct mptcp_data_frag *
-mptcp_carve_data_frag(const struct mptcp_sock *msk, struct page_frag *pfrag,
-		      int orig_offset)
+mptcp_carve_data_frag(const struct mptcp_sock *msk, struct page_frag *pfrag)
 {
+	int orig_offset = pfrag->offset;
 	int offset = ALIGN(orig_offset, sizeof(long));
 	struct mptcp_data_frag *dfrag;
 
@@ -2176,7 +2176,7 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 			if (!mptcp_page_frag_refill(sk, pfrag))
 				goto wait_for_memory;
 
-			dfrag = mptcp_carve_data_frag(msk, pfrag, pfrag->offset);
+			dfrag = mptcp_carve_data_frag(msk, pfrag);
 			frag_truesize = dfrag->overhead;
 		}
 
-- 
2.55.0

