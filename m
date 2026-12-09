Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799440;
	b=OWDGCxqQB1ST7tknl9DcIRsselChLY2g6y01wa2m3eoiUiWam3N8LVIuSda/lFaiXxAe
	 sQBB75LdQZV5YkNmCvcOiQlIDQ/sh9UifEwHqwN63hnUzHVHuWp9qtxZeNXS2Z70G80+3
	 y3KHRsa0ozdTRTRbFnJ10ED1jj1t/XdvchW6KdclVd/T+lVCzHZTpvKZWApBxTMr7u519
	 0ejLcxuUQt7d0gn0JxqbbeGwbk8Ph86nxVIXbfnLPoyILXm7Rfi+e9/J/p51fl9xz+YPe
	 +cVKMN8USxJW4vbTRhmdGneUu6/mq4oT7PHvn7Vl4Tx3D1TEcxG04LdSoFi/muqrqRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799440;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=v82MQ35jj1mziTwGEj9ZDRMaqKEKUOSNnRVCp/8i+B0=;
	b=hF1SJNT2iSQIbG43PJq97fXCr4CoUj8/NA0o8mZ+Q4YXVqg1hlgnWSXr+ZvipXBvIRJM
	 B+/k2hpBaAuKTHHWqPx5oiXEoNvUkWbML2hv+YZctI5Q0N7F69mQexQdcu2KdnvLnQCFp
	 jgovqrefrBIJ1PZkZeKkqT18aDdJymglcqkzPuEcudZGgFh4MLGbviNfeYDs9GOJZhFZn
	 5mH7NZ2ZP16qwKD0+Fg1mBm+SJQktiEAie93eZyxIwmxzzgd0iBd1PZgrtqbU0k+SxdH6
	 +eV5yxCnp+h6Vk9izaAbcTf+kIxNr08rOSQcxs2aR/th5OdkdN/hwWgLY+cHxvMparw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLndcnbq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51D0606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 06:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLndcnbq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 987E61F0092B
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 06:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799439;
	bh=v82MQ35jj1mziTwGEj9ZDRMaqKEKUOSNnRVCp/8i+B0=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=CLndcnbqsfOeavis7qFUZTGorMonRSwzv8wbmNJgC1lIkPB+gcG2kbVy65zVxPQAq
	 MYfkVxGHeT/cbVCPSga4ZRdbvKUaj8m+kPolxCxBEjd4T7RYENCyGWMiD1AZdQCmoe
	 5pOlRZsrtVrWcwa/3g1foWyMZc4zn0Esy+jFWVlWfZj7D5cdkWKtneV6Ww5Htp8gnr
	 36mYSdqa4EPLGUp2GThlTf8Mxbce36ymTC5AystiOc1TKrXXA5Oo9CRaFzHp70f9OE
	 A0p6dBCJeBy7OxmNP7F8CW/HElhEL3H6pOeRYbjJfIR3S8fLDNWYW6QBG8SKe6itPN
	 CSeYwWELHkaRA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v13 04/10] skbuff: factor out __skb_can_coalesce_netmem()
Date: Wed,  9 Dec 2026 14:57:02 +0800
Message-ID: <3c74ea249ee2d8ec34a9c0748f47ff9e2e6b2686.1796798997.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796798997.git.tanggeliang@kylinos.cn>
References: <cover.1796798997.git.tanggeliang@kylinos.cn>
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

skb_can_coalesce_netmem() refuses to coalesce a new fragment into an
skb that already carries a zerocopy ubuf. This check protects the
existing callers, e.g. TCP, which charge a full PAGE_SIZE of truesize
for each zerocopy fragment and never coalesce them.

The upcoming MPTCP MSG_ZEROCOPY support retransmits a pinned user page
in MSS-sized slices and does its own truesize accounting, so it needs
to coalesce contiguous slices of the same page into a single fragment
even when the skb has a ubuf attached.

Factor the page/offset contiguity comparison out into a new
__skb_can_coalesce_netmem() helper, and keep the skb_zcopy() check in
skb_can_coalesce_netmem(), which now wraps the helper. MPTCP will call
__skb_can_coalesce_netmem() directly.

No functional change intended.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 include/linux/skbuff.h | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7a14..e1484290548e 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -4011,11 +4011,9 @@ static inline int __must_check skb_put_padto(struct sk_buff *skb, unsigned int l
 bool csum_and_copy_from_iter_full(void *addr, size_t bytes, __wsum *csum, struct iov_iter *i)
 	__must_check;
 
-static inline bool skb_can_coalesce_netmem(struct sk_buff *skb, int i,
-					   netmem_ref netmem, int off)
+static inline bool __skb_can_coalesce_netmem(struct sk_buff *skb, int i,
+					     netmem_ref netmem, int off)
 {
-	if (skb_zcopy(skb))
-		return false;
 	if (i) {
 		const skb_frag_t *frag = &skb_shinfo(skb)->frags[i - 1];
 
@@ -4025,6 +4023,14 @@ static inline bool skb_can_coalesce_netmem(struct sk_buff *skb, int i,
 	return false;
 }
 
+static inline bool skb_can_coalesce_netmem(struct sk_buff *skb, int i,
+					   netmem_ref netmem, int off)
+{
+	if (skb_zcopy(skb))
+		return false;
+	return __skb_can_coalesce_netmem(skb, i, netmem, off);
+}
+
 static inline bool skb_can_coalesce(struct sk_buff *skb, int i,
 				    const struct page *page, int off)
 {
-- 
2.55.0

