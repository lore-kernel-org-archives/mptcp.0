Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712168;
	b=YMQJfBDXeum0I9EmCdbj0utbCsm6DHIEgNXN1SwvMlYKpTdi8fImzGdy4KQIBfOIeUEQ
	 9A59MoCGpZ/TJzA/l9jEeYnyOo1z52J0JJCaFQKvwT+V1GTOTceHU52aScsDq4U8oIxTz
	 KATsFO21h8qVOTvBP0DPHWWvY/c0exhe9t/RWTnxT1y9vTqI0g24Aeu7TbZwcpsA67KiS
	 oR2HELFo5IxsM54YDWYn00ckgVMJq5pA6QensPPnzPE9Kw+ffOI21QvC2ovJpuGjq3tOE
	 1morPbiLFqG4WUrV0RFFxCpc74FCjzMEuMayOUXDbQmya2TRbHuPc2RPuJQ3U4J9eMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712168;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=h02umfB6s41Hykd6/S+s1lcH8QyDgE736PC79Qh9AKQ=;
	b=Aq8q41sM8dOoZUgaeS8Obsq31M8Pi9Lj9WmSCC8DdnjoPaEDJ6RnEyqL9BR8QxfGN0Jy
	 oySggSfePJ8Ko920K/s/cbFeyh1OLi2T3+axh6vChLslJzD3OwXUvmB+UOZYFz28ped0A
	 BDsJrsRg5DvoSrWjr0yvYGv6af6+/7LQx3WXh4Cn8SqKFyUyNUYcU2VD3VJtvdHBedfSU
	 1NxGGmkJOiQONpNdgTQ9Gen/kgCErOANXHLzzfA/9HJMl6Zl/3zyJ3MzmbLSDLTt4xM8Y
	 kJ4E6S0lnRiIWBYF5cGAw+AmbVouZM62CCDPcOPG1koa+aJK1f5tbFia84ls+4pM5Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vgdj7EiU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40225606A683;
	Thu, 31 Dec 2026 10:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vgdj7EiU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1BFA1F000DE;
	Thu, 31 Dec 2026 10:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712168;
	bh=h02umfB6s41Hykd6/S+s1lcH8QyDgE736PC79Qh9AKQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Vgdj7EiUzvUeEjOVhvCOM05mgUB+9ijMFrcqlL0C3aKJ8xq62Mpqtzmaoqph3WLR/
	 w4s/K5zviATjGe4tKYFFktmN0vdjAf+OMjHNIPJBpBK604f+l7FaENCll7XliTOCMz
	 RFbCM6E2c3YXdRr1gW+hQZ1QWUxyxdbFRR7bPqO2/zxtSlvAil/ObWuu/87UMknTXW
	 WNZWquKAQM/wvVBCUH/NxFpLlQTnMPzSalXXok5PwywL9KkeYmKBs5Tp1t4iHDUxh9
	 dasBhnwtUxylU5q6+Sn8HkTxWFlx7O5JkbX4g+oIAMWdHb6cug1BGWheUdMtbbpUac
	 9VqzIBwjyOWAA==
Message-ID: <530274e5-49d6-4f6b-b37d-6bd0928bf286@kernel.org>
Date: Thu, 31 Dec 2026 11:16:03 +0100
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
Subject: Re: [PATCH net 09/11] mptcp: pm: userspace: don't set accept_subflow
Content-Language: fr
To: netdev-bot+sashiko@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, cuitao@kylinos.cn, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, stable@vger.kernel.org
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-9-ab56669a26ee@kernel.org>
 <179867515613.2435140.1794032751400865984@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179867515613.2435140.1794032751400865984@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 31/12/2026 00:59, netdev-bot+sashiko@kernel.org wrote:

(...)

>> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
>> index 64a186438c620..724dd670bbeb2 100644
>> --- a/net/mptcp/protocol.h
>> +++ b/net/mptcp/protocol.h
>> @@ -1296,7 +1296,8 @@ u8 mptcp_pm_get_limit_extra_subflows(const struct mptcp_sock *msk);
>>  static inline void __mptcp_pm_close_subflow(struct mptcp_sock *msk)
>>  {
>>  	if (!WARN_ON_ONCE(msk->pm.extra_subflows == 0) &&
>> -	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk))
>> +	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&
>> +	    mptcp_pm_is_kernel(msk))
>>  		WRITE_ONCE(msk->pm.accept_subflow, true);
> 
> [Severity: Medium]
> Can accept_subflow still be set to true on a userspace PM msk if a refused
> MP_JOIN races with a disconnect?

(...)

> The unlocked reset is older than this patch, and the note below the "---" line
> says that "mptcp: pm: take pm->lock in mptcp_pm_data_reset()" will be sent to
> net-next later. Since this patch is tagged for stable, would it make sense to
> have that locking change backported as well, so that stable trees don't keep
> this gap?

It can be backported: it has a Fixes tag. But this race is only
theoretical, not new, and the MP_JOIN is still refused at the third ACK:
no need to have this other patch in this series.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

