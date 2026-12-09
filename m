Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808877;
	b=Es46BiWObL8qbYvcgYov1eLDlxkCAPGn84hxcJ9Q32f0+Giz7QGpmC+hPZWuRE6eDldp
	 A/D+0T4ZHS9bPDcutYecani3IGM7JjfI2pRE8oSCBP0zIm+SCa7u/29rL1ZjFy7mcG1j8
	 BDRcSkFBsC7MRQ3OIOfSL59XhV9x7F9xg2smSx+5VQDSwXl7qIHB1GcORJYlTUHvpsFg4
	 Ap4JkPVW3pCz2XkIHi1h148rMkpD4OoVgaxynfqm9hT5DIY7ErUpMZVZz9AvyNwDMI5XV
	 jONlZT0CzCfWZDzlrsr3iY1dE9xxZqanyyunOhewll7/+JOTw3NDiCij9KPyQC/sRKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808877;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/bdwMUf9zJruiZBVRyiKuoUixh27li6Je7XGooplePo=;
	b=5imltk+3xHkoBhoo2TWYSjZsFVqdxg3OXKeQC/CdHr7S1mh+r5/g2Zl1mxhr2m+quK6F
	 IxVa1qpyoSznh55tzR73gwQMsWWZqjKYSYLEQWjK++u6wj98AaStFKimj9Tn4Qd+uXMaQ
	 83lT4QC+HspJ//58wEHVo+LRvhtTe2mrpyuc1ma1OVKfhtxFJGtgYuD2sjCQK5L+7Pg4/
	 eCtgvHUL+kXnr9WJzbhR6TmZvjZfE1RobOT5d3ay4FmI8VAgsaOeq3A0uR0uX/uOvlJ6P
	 Guq7NUgX0lvkTNaV/3nFnzhS4LX+jpWjqWWDgOChAOq9faN/F0AtdjNejYB/h6yPsJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WT0hgJPI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A005606A32D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WT0hgJPI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E5601F00A04
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808877;
	bh=/bdwMUf9zJruiZBVRyiKuoUixh27li6Je7XGooplePo=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=WT0hgJPIxk9rIZZe9G5/qhmjTEmvjxN5G/YQntxlxPNBjbSK3gsbPJjekOlSWt0K0
	 cFHSbiVvFszcifqeyQdhpQwOBqHixfmtKv9x0cerrMXPjycz5NJpIfdel+fJJftiX0
	 WQxrpUglU1mX5IuMl3qQOv9a4rQOiMCzxLO4W/mATU+J07vImgNkcdkrDPRd4sAOJM
	 4JZaZwV/1CmDWt+GlIAyE1SkRSJ0Qbi/zF/7BKHWrntIvJKpXlF6FuAQgWEhRwbIgl
	 hYh8tNKQ4sAcLwtgF9uaZ01OggcZAOTLWdgEMvcRwR5yI05DeFHx8szaOptZVq4VvB
	 ptM0T8ZNjZLGA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v14 04/11] skbuff: factor out __skb_can_coalesce_netmem()
Date: Wed,  9 Dec 2026 17:34:20 +0800
Message-ID: <40366798b2a72d068e197379b3e7ed03c148d60d.1796808587.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796808587.git.tanggeliang@kylinos.cn>
References: <cover.1796808587.git.tanggeliang@kylinos.cn>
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
ubuf_info ownership and refcount invariants: an skb can only hold one
ubuf, and callers like skb_append_pagefrags() rely on it to downgrade
managed zerocopy state instead of merging non-zerocopy data into a
zerocopy fragment. TCP's MSG_ZEROCOPY path does not use this helper,
it coalesces contiguous slices on its own.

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
 include/linux/skbuff.h | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7a14..461d3818dee6 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -4011,11 +4011,14 @@ static inline int __must_check skb_put_padto(struct sk_buff *skb, unsigned int l
 bool csum_and_copy_from_iter_full(void *addr, size_t bytes, __wsum *csum, struct iov_iter *i)
 	__must_check;
 
-static inline bool skb_can_coalesce_netmem(struct sk_buff *skb, int i,
-					   netmem_ref netmem, int off)
+/* Like skb_can_coalesce_netmem(), but without the skb_zcopy() check.
+ * Callers must keep the ubuf_info ownership, SKBFL_MANAGED_FRAG_REFS /
+ * SKBFL_PURE_ZEROCOPY state and truesize accounting valid when merging
+ * the fragment.
+ */
+static inline bool __skb_can_coalesce_netmem(struct sk_buff *skb, int i,
+					     netmem_ref netmem, int off)
 {
-	if (skb_zcopy(skb))
-		return false;
 	if (i) {
 		const skb_frag_t *frag = &skb_shinfo(skb)->frags[i - 1];
 
@@ -4025,6 +4028,14 @@ static inline bool skb_can_coalesce_netmem(struct sk_buff *skb, int i,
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

