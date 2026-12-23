Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044499;
	b=JCeFkRqATB2fBPwnSEr3lxEjRfOTxkxoQyC9rZdWU0Zng81y0i2DKYX0pqAehp6IHeCC
	 6ulyrS1sMJahXSB/xpfhyeH4YB2TxLFAMtbKkzS87cqCcOpgARPhzQFnhGWQ7Sxckkith
	 OQDnygfVZEy0zxCzcu1OltkufGAqV+/255WLgykBIvCdpaVOIEXgglzlzkLzOI4r7uCTZ
	 +uWgaQVC0KSrLxzgOzAVyzMRvWVsPvZlvYjA5tBbcPYucABpUmSBILWnSvw+eWmoYU2tP
	 Q1qF221FflAr72aw5TgSVmggQt3JICGIzAvOAKpx4fyKfYl4yAm1Sr/x6XQ0jWFXgfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044499;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Uy5HucyvTQdVYAAwzkaFIdumOK+/Mb654vLbicxWWYo=;
	b=Fl3zX1/HMyj7+a5t0DUndzvJvoVAi/RpaqbdbfIuRYru1VivTU+cyVY2yQJGoM8Ttu04
	 11nM4s88f3sBi5InKi00HvwrC0TPfizGJgNWn1JltgDaAzd0oVjJxvwbw9A+EGM+j7FHL
	 1Ht+BbIigZtzWiXM3gPAWHVt5tBaG/pZFO5UCUqXL8Zp3RhIXQxZ54Teg+yGEdYrrLFI4
	 jV51gwuAsrsnwAfl+cWHe+ieSD6oQblFuI00aci3+XRFqmSeD+Pb6TdL3OfhXI8H2FKwR
	 CXPW5Px5VzHjYyOnwxC+xyToCX1m7JtjXSsw7BeBl0mfjAf8xGLic3UKYGTG54eJ93Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xSfnDr7r;
	arc=none smtp.remote-ip=203.205.221.202
Received: from out203-205-221-202.mail.qq.com (out203-205-221-202.mail.qq.com [203.205.221.202])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAC6606A31F
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BAC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xSfnDr7r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798044494; bh=Uy5HucyvTQdVYAAwzkaFIdumOK+/Mb654vLbicxWWYo=;
	h=From:To:Cc:Subject:Date;
	b=xSfnDr7rnEkfgIBM9uo0pNCquuroccc/FXZ6zKOMpmefhajtT3GWEgzLqiWU8sLq2
	 P/LSVwv3xgAfv/cWtHaPF79qBh0jjRV+kxjJBCXI1I84c/m5Ums+bKj8XflUNgrL4m
	 xTyjr9TLZxUCm7Q/I6Z5XWUIt/ntNfRdIL6J0SxA=
Received: from localhost.localdomain ([111.55.9.132])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id C0B8F824; Thu, 24 Dec 2026 00:48:11 +0800
X-QQ-mid: xmsmtpt1798044491tpikn3yz7
Message-ID: <tencent_90D9A4C3956D5EECDAD711A73E9121057F0A@qq.com>
X-QQ-XMAILINFO: NYWR1JZzYCQ41h64Sgp9+a1/HhPesWnpaAPNk1tC3M8WCXLoPIvwdWXAARp2pt
	 fL7bmxaK8L76fgL8vV5g+htHqFVxnCOQyM89KkvAwFSBhCyWEVNyl2449SE4vV6y2i6oP4va8k9N
	 8FnUbWAwzM4zFrU/WlMT4H5McbingqOabn2LHskxmgjF/g9zf5pE6l43iFM0z45azs8LpJ1ufU+R
	 WEt7vLt82pQbZoQXn50nNPF+fjiwQ60paMbJR197CclAqEAgvDfVuuv+gXpo+qLm1z0PYVMWMBjH
	 VR2wHDygJ+BgUsaTwBnxa1V7sdiPNwrFtZBMhPL4Tmqvy0FgvVHcmKzHEvsKIfcZtUO/5biNBpOz
	 nsSPA0LVavqAvaJJv+ukz5XqAE5oQSWtB+JlMxnTU8qOzruM62H3CjZ+qEg15zP6wL+REhVoJ4T9
	 tPxXU7rShd3KEm1gNbS5FbE6aAw+FBMo3EKOwBkgz/jrR9B/1p5QDaqEtS1STDaJkYtDtzzaQksN
	 fzw90ATYSWZzWuTo4hCCTXVcvridaNZeFHDHSEXvHe+NUWH7abcDkfb6LcvqRCNV+seLZ0sRvjn2
	 cUuVhWT/2caDYp941ZUhXVE9jyKBX2IrN6A+ZR6ZWfjIpKWg6Fc0Z4SLncF6b8OiC33jkK3vkmTd
	 vM259Xz5FbFnPu/OrFVbxI3TFP9z5iUyqCCKcWMWaCQLMQq+mxnGK37ziLTcBPwcM7nnx+t1NCUm
	 eBshQoAc/R36zKwoqqEST6b+ImFmdqS1sfKeAYBfC8dkDVZl6UFfiT6oJt5KWbksMz9ng5ZwyGoD
	 dbNa6AQgWMHEGUr7mRVXtziq8G8p5A/q8G8aboVABfutjLMlZ3+m7Dvck+AMPaH6WW8xI3/Aa2ae
	 G2NyyhIbc8DdGioAF3ron0KymOGxusZ3Yr0L7xqE1MWC7/nCmRqhR3Fy3DwKa3VYZZJKtOdbnA6T
	 tQwsUpAr3C+7aSqiTPFaqDSFcYO1ZA7R54MavlWPIABa959A17i2qyj0l0EUioMYMKmsHTEYOZFT
	 /OdD8V0q9nrfdxLgSQJzCDKaO5jhlVyoLPebTETqM0j6CgjVJDt+XZKZURGOU=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Hang Nan <2122295973@qq.com>
To: Matthieu Baerts <matttbe@kernel.org>,
	mptcp@lists.linux.dev
Cc: netdev@vger.kernel.org,
	Mat Martineau <martineau@kernel.org>
Subject: [PATCH net v6 0/4] mptcp: token hash ordering, token 0 and recycled sockets
Date: Thu, 24 Dec 2026 00:48:07 +0800
X-OQ-MSGID: <20261223164811.81548-1-2122295973@qq.com>
X-Mailer: git-send-email 2.56.1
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

This series restores acquire ordering for the mptcp token lookup, drops
sockets that are no longer on the token chain, and refuses lookups for
token 0.

Patch 1 converts mptcp_token_get_sock() and mptcp_token_iter_next() to
refcount_inc_not_zero_acquire().  These sockets live in a
SLAB_TYPESAFE_BY_RCU slab, so the re-check of msk->token and sock_net()
after the increment only rejects a recycled socket if those loads are
ordered after the increment.

Patch 2 closes the window that ordering cannot close: on the passive-open
path sk_clone() publishes the refcount before mptcp_sk_clone_init() sets
the MPTCP identity, so a reader holding a stale pointer can end up with a
socket that is not hashed yet.  Both lookups drop a socket that is not on
a chain after the increment, as __inet_lookup_established() does.

Patch 3 makes mptcp_token_iter_next() also require that the token still
hashes to the slot being walked, so a socket recycled into a different
slot is not returned to the in-kernel path manager or to mptcp_diag.

Patch 4 rejects token 0 in mptcp_token_get_sock().  No connection is ever
assigned token 0 by this implementation, but it is what
mptcp_token_destroy() stores into a socket being torn down and what a
freshly allocated msk holds until it is hashed, so the comparisons cannot
tell either apart from a match.  The value is copied from the wire by
mptcp_parse_option().

None of the four has a runtime trigger; they are static arguments.  Patch
1 is additionally argued at the instruction level (on arm64 the CAS
becomes CASA; on x86-64 both variants compile to the same lock cmpxchg)
and KCSAN cannot observe it, since it does not model reordering of marked
accesses.  The pre-existing mptcp token KUnit tests pass with the series
applied (pass:4 fail:0).

v1 -> v2:
 - Point the Fixes: tags at the commits that introduced each lookup
   instead of at the refcount consolidation.

v2 -> v3:
 - Rewrite the rationale of the ordering patch: the acquire pairs with the
   reuse window published by sk_clone()/sock_init_data_uid(), not with
   mptcp_token_destroy().

v3 -> v4:
 - Drop the reuseport acquire patch, which ordered nothing at that site.

v4 -> v5:
 - Add a KUnit case for the token 0 guard.

v5 -> v6:
 - Use the "mptcp: " subject prefix, as requested.
 - Drop the KUnit case: it used mptcp_token_exists(), which is not
   exported, so it broke the build when the test is built as a module, and
   a case for a !token guard is not worth 50 lines.
 - Add "mptcp: drop sockets that are not on the token chain after the
   reference" for the passive-open clone window.
 - Note in the token 0 patch that RFC 8684 allows the value zero, while
   this implementation never assigns it.


Hang Nan (4):
  mptcp: take token lookup references with acquire ordering
  mptcp: drop sockets that are not on the token chain after the
    reference
  mptcp: verify the token slot in mptcp_token_iter_next()
  mptcp: reject token 0 in mptcp_token_get_sock()

 net/mptcp/token.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

-- 
2.47.3

