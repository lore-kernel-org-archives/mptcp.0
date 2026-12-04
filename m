Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375312;
	b=jWEOEtNEJs3sLCULhmPrTdcvd8nXsfIpsJPs8gy9f7i4X27VX6MGcD9Ze0He8fITQ3c/
	 wy9R8WHBsJHQATZfJvawk4Y5bxQsp9RMHjDlgBvhJcPUdYcikvLNsn84ph0LImWLrEBOM
	 /KHVfzfiwvBHSblz/tRDawRlRHpPJFImbgLZ7GKpnJGAkQlKmrTGhHqqELMgLvMzSSGKf
	 1WWnpy1LoqYZGSRfkk5iO9tJUoE8JRnP4kHnAJ7oz4LVJCI04qypsPD+5Dq+RxwO3Np0W
	 rt/lpVC1mGCBUkVVWWu93t8a8uPZc1i4tv0sd35qAWxcha3WBBql1AUziMXalE3I1NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375312;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:
	 In-Reply-To:References;
	bh=im6lYIzi8rLtkokQIeUISCqDEnRIs15MCvq/qjZFDMY=;
	b=DkS7NIdSzFGZEkmtrwy8/NJrwMtIlf3E0IcQ8hKMdKjFuTs0Un+t7DmmmKtdleh8p7eJ
	 uDAjX2z2omONpkcqPBg0whxMoGu21XIXohiduUEDF5Mw8uE0L9JYCVu3EfScmcCaKLV6T
	 TCjyGHhjAA/hFvLhTONQwroRuqK03uP/PlGkZpeIrGxNZzJYQ1RWMSU7cED+tGlZfEVmm
	 8JcaCSv+Ax0qvgosOpOX57cpHqIBOB8ujkA1bbSGBq9fpEYywzg1Egp5XwLna+jq7pdvw
	 9AnrVA3/CpFesK3ZvBr2R7ePcEWKsZKIeIi5nr2VE2A11YqigyuMA8iZRqHYnNlsgxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hGkV3sCE;
	arc=none smtp.remote-ip=91.218.175.74
Received: from mta0.migadu.com (out-74.mta0.migadu.com [91.218.175.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEAEF606A322
	for <mptcp@lists.linux.dev>; Fri,  4 Dec 2026 09:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEAEF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hGkV3sCE
X-Envelope-To: mptcp@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=P/Cau5gXxdbyNa4mRxEmWyvKDdPOiU/9Kona3zXzX8k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796375309; v=1; x=1796980109;
 b=hGkV3sCE+YB1GGF8HIzTibWPKKnjA4oEIqOzGHj+apn7fNZaXXOMmelfzhxCR0knPPujvZn4
 hmrJ5kNF6HDft1qnVQzcQ3eNila737117+z1T8nA4mvO0WFgm3VCDISZKXJzkmQp/Hj8DAkhVvT
 UKMoUBcYjI+2O9AJxILhdCbA=
X-Envelope-To: mptcp@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 803e04b409c757a3;
	Fri, 04 Dec 2026 09:08:29 +0000
X-Mizu-Trace-ID: 803e04b409c757a3
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 04 Dec 2026 09:08:29 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: gang.yan@linux.dev
Message-ID: <a4fd047804d037db1e66bd4c3931e7e5f73db453@linux.dev>
TLS-Required: No
Subject: Re: [PATCH mptcp-net] mptcp: check app-limited status on subflow
 sends
To: "Lin Lei" <llleigoing@gmail.com>, "MPTCP Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261204020611.3657002-1-llleigoing@gmail.com>
References: <20261204020611.3657002-1-llleigoing@gmail.com>

December 4, 2026 at 10:06 AM, "Lin Lei" <llleigoing@gmail.com mailto:llle=
igoing@gmail.com?to=3D%22Lin%20Lei%22%20%3Cllleigoing%40gmail.com%3E > wr=
ote:


>=20
>=20mptcp_sendmsg_frag() appends payload directly to TCP subflow skbs,
> bypassing the tcp_rate_check_app_limited() call in tcp_sendmsg_locked()=
.
> Once the initial tp->app_limited (~0U) mark from tcp_init_sock() clears
> after the first acknowledged data segment, a subflow that runs out of
> data to send can produce unmarked delivery-rate samples
> (rs->is_app_limited =3D=3D false) on subsequent writes.
>=20
>=20Unmarked samples from underfilled flights can overwrite the saved
> TCP_INFO delivery rate (clearing tcpi_delivery_rate_app_limited), count
> toward BBR's full-bandwidth test in STARTUP, or pull down BBR's
> windowed max-bandwidth filter. Commit 6d0060f600ad ("mptcp: Write MPTCP
> DSS headers to outgoing data packets") introduced this omission when
> switching mptcp_sendmsg() from sock_sendmsg() on the subflow to
> mptcp_sendmsg_frag() and do_tcp_sendpages(), below tcp_sendmsg_locked()
> and tcp_sendpage_locked().
>=20
>=20Call tcp_rate_check_app_limited(ssk) in mptcp_sendmsg_frag() once
> payload bytes are scheduled and before appending payload to the subflow
> skb and advancing tp->write_seq. This covers tail-skb appends, newly
> allocated skbs, zero-window probes, and data reinjected onto a subflow,
> while skipping early no-op or error returns.
>=20
>=20We hit this while testing MPTCP with BBR under periodic small writes:=
 on
> a 100 Mbit/s, 4 ms RTT veth link, 25 writes of 200 bytes spaced 20 ms
> apart after a 2 MiB transfer reduced the subflow's BBR bandwidth
> estimate from ~96 Mbit/s to ~2.7 Mbit/s. With this check, the subflow
> marks sparse sends app-limited and retains the ~96 Mbit/s estimate,
> matching plain TCP.
>=20
>=20Fixes: 6d0060f600ad ("mptcp: Write MPTCP DSS headers to outgoing data=
 packets")
> Signed-off-by: Lin Lei <llleigoing@gmail.com>
> ---
>  net/mptcp/protocol.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
Hi=20Lin,

Thanks for the patch.

It seems to address the same issue like a recent patch from Geliang [1]. =
Right?

If so, could you plase test your scenario based on Geliang's patch, share=
 your
test results on that thread, and add your Tested-by tag if it works for y=
ou. If not, please feel free to leave a message here, and sorry for the n=
oise!

[1] https://lore.kernel.org/mptcp/4fc318fc6b3764ff8ff0547f7a9d69ff707fa3b=
1.1796308130.git.geliang@kernel.org/

Best regards,
Gang

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 550e7aed42a8..f3950d55c3b3 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -1536,6 +1536,8 @@ static int mptcp_sendmsg_frag(struct sock *sk, st=
ruct sock *ssk,
>  }
>  copy =3D avail;
>=20=20
>=20+ tcp_rate_check_app_limited(ssk);
> +
>  if (can_coalesce) {
>  skb_frag_size_add(&skb_shinfo(skb)->frags[i - 1], copy);
>  } else {
>=20
> base-commit: 9442ea6c3dc61f5d85d5062eb31a5437c260eba6
> --=20
>=202.43.0
>
