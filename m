Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385870;
	b=j5d8b4NJTGFD+bz9bP1NPwZo9AD5ITr43QXk7QkSLp6yPIn+lisw51wp0QFgKv5AWn0h
	 dzw5FcafqU43qHeSsm/UZcDgI20xEtVOpCFHmavBI25nVetulHbnB5l/ZfPH8UEftdarK
	 xHQUsem6Har72RQ6y5AGnR8sQQ19+Ssfb85Hnxyw+M8AW30KiPg3vCZVOQSheVLD+h3PV
	 yCiprUqsaa3ZDXOXLVMgLU18B2NRCdIkYFSbirza7a2VkLZ6L7mpoBY/EVIRPi4cqPs/4
	 NV57ttkiHZnv5XPWGf2WhllVxmskdUPzKrOEN9l5VgNWVdjxBZJfS5kfIsUTbrpFnvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385870;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Vyeopx/wMdx3hzouoHe8gR6DXh4KpMLHGyT5SIdIg80=;
	b=46+bUWRq4iraL7i0Ltme0azGVi6bzi1DJ+4L5co24VYvDyDEMYb/nSXq4LrgPSBm/LXV
	 BzWjQZ2zN52BCWvBKGUl1DHRcv9Pv3RTXH6erpzKahoEPZE3AZDSBovHi4fRZgH3WTvfZ
	 T1IeVgfeCCFZEPHxlD9cvYqlecVRBtM3CcL2+aJ+p8bgukUSYed1RSqObJzE44OpwVC93
	 UBL2Pcfk7WdGGIflb/e57Qqn45F3YxQpSEBXDRpr6IxI5i9Qtx//kieUxBtwhUVQJossv
	 W4eOVF9K0Xk2TqC3+V+XWYDM61ltOhSJERX0JmYVi9wjD+9gNDcJ4/aFXEkYcvVFMpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNwZfmQ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4116E606A32C;
	Fri,  4 Dec 2026 12:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNwZfmQ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 465E61F000CE;
	Fri,  4 Dec 2026 12:04:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385870;
	bh=Vyeopx/wMdx3hzouoHe8gR6DXh4KpMLHGyT5SIdIg80=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=XNwZfmQ1ygSRMpteTgPNwz3G8wmA8Er9cFsdRTyCLUgvcg0Msjcl7wYMF/ncFi4mo
	 BdjOxTiQevkT/Zpt4Dh9ZAk8lgGccygEGY22irrC+54QroI1YYilm49DySJDZ+4FW5
	 OX4wLJJqIFuy0Y3v8ic69KaBhKF5fjgFCo7jkYxrio1d328LYUa1yR7LSJSSquZwNt
	 wx15zrPcsg1bMeJbkHlOmNzkJ2rA94+Kv0lnkcuqKtJuG1VJXqWs/sZTgy1wGsZ1I2
	 E5Ak4CPCy51COHnWks2CmBS46DMVVZaIWypyZWS1reX3wLssK0Ro1ojD56QpCeLDhu
	 Nb6nULRGDutfw==
Message-ID: <45598bd4-f7b7-46ff-a937-6996cb6ae8b9@kernel.org>
Date: Fri, 4 Dec 2026 13:04:24 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net 2/9] mptcp: keep an orphan while it can send its data
Content-Language: fr
To: netdev-bot+sashiko@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, dcaratti@redhat.com, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, mason@kernel.org, stable@vger.kernel.org
References: <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-2-9f03efcb1a17@kernel.org>
 <179633470902.3146.5343522154219240904@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179633470902.3146.5343522154219240904@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 03/12/2026 22:51, netdev-bot+sashiko@kernel.org wrote:

(...)

> [Severity: High]
> Does this cover connections that fell back to plain TCP? 

(...)

> Should the keep check also account for data queued in the subflows on
> fallback, or should fallback orphans be left to TCP's orphan handling?

The latter. This is a separate issue, since v6.1, so a different patch:
after a fallback, these orphans were already reset before this patch. It
is fixed by a patch already in the MPTCP tree, but with the "please send
smaller series" request, I couldn't add it here:


https://lore.kernel.org/20261124-mptcp-cmason-fixes-v3-5-416c0920c73f@kernel.org

>> +
>> +	mptcp_for_each_subflow(msk, subflow) {
>> +		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
>> +
>> +		/* a live peer acks at least the probes, every TCP_RTO_MAX */
>> +		if (__mptcp_subflow_active(subflow) &&
>> +		    tcp_jiffies32 - READ_ONCE(tcp_sk(ssk)->rcv_tstamp) <
>> +		    2 * TCP_RTO_MAX)
>> +			return true;
> 
> [Severity: Low]
> Can this unsigned subtraction underflow?

(...)

> Would taking a single tcp_jiffies32 snapshot and using a signed
> comparison avoid this? mptcp_close_tout_expired() just above already
> uses time_after32().

Yes, as in tcp_rtx_probe0_timed_out(). In this rare case, the orphan is
reset, as before this patch: this can be improved in net-next.

> [Severity: Medium]
> With only this patch applied, what limits how long an orphan can be
> kept?

(...)

> Since this patch has Cc: stable, could it be backported without those
> follow-ups?

No: the next two patches have the same Fixes tag, and the next one has a
note for the backports about that.

> [Severity: Low]
> Can this restart overwrite a close timeout that was backdated on
> purpose? 

(...)

> Would the orphan then stay around for another TCP_TIMEWAIT_LEN with no
> usable subflow, instead of being destroyed in this worker run as it
> was before?

Yes, in this rare case, the orphan is freed one close timeout later.
This can be improved in net-next too.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

