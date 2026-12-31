Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712148;
	b=hKR2rULSl2fXmhw2TE7f5w7zoAYh/RQCwisQDc3pqV5RY80uQQK0nrY/10XvYr+sVNWA
	 5XuXGoAJRIgvZsPRStleqvSVE+lkMbOccObXEvxKPt1ffxmb0OiTtmgTWOhMquzwB1ygt
	 rPkWNCgq5VDK63hSE+V681B6yW2qnlrADEv5ug1AnjCAxEDYf6I/tSh/HNZ1MkQBzAJLU
	 zUth1BIC220k+i1RmJ79iPHLf2L6AnlOGqDZfGXfd50zl/oGthdphqffgXHW63Ge8cxIA
	 hNs+pz2uztTbqMbt0qfCBRm8LXmoFthYvR3Cpeelqg/+PUuzpILvLg530j53/r04tKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712148;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FOLURsOWUb8yrx1gz1kk5NtK1Jdfhr9IZsAilufaFN4=;
	b=PON6PGcgE13HdV5eNDx4kn32601p+NtoZL+rI5blHB7b3X3QLr23a1KHnnODPkNCBLas
	 shdKIbwCWJpTGW9JVH2MGz3bucDs6q+97eMvHqxBFEYxCrop0sG2w+R147l8AC6JnAdyf
	 eVe+nUotMk5pLJW0nklqFcK73pGvTryAk4Zh/numeta7U8ygdX+xqdPK+Ior6YBbasJCR
	 eSDcsYVEhF9aQc9IOua+3RmwjT5AhAp/tD1XIa2Jk93dkg+vev8QFx3NerVjCcJZVfTvW
	 WIdiRecCQNX3Ww94Cl00iH7aRl/xKp3mzKMi7dOw9PMcr4Sbz2eHdVHOe2BNmnI7Wyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NRw/0UH8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 836DE606A31F;
	Thu, 31 Dec 2026 10:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRw/0UH8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3044E1F000DA;
	Thu, 31 Dec 2026 10:15:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712148;
	bh=FOLURsOWUb8yrx1gz1kk5NtK1Jdfhr9IZsAilufaFN4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NRw/0UH8/6RInA3Wf2c+/BeQykzgli2znCFaCuRllgcv67S1C345xVt5ZChOBsyGB
	 +qrGZIlrLUpkvzu9tPqkBZejfaLr0NJ+SPqNMC1zoilxebCp3QZRGWnAOZthN18jR6
	 zh5RWulLmiHGuY06Jxh8qe4P33YwRZ3g4IAqWn+c0vzPm5sMcACjvmnMJmDxUcGpHT
	 zpOYmLJDPepVhyUdqIgcEFklaq1atsKekuAwCCljYy48Q42Tproh0CYZ/3cYGyu/HS
	 nMhxUaWkDrVpAXSozuzxZM0AM+UTwBw62XO3/I6vTx4NYS5YJGyQxMp/FKHAdtk+od
	 y+CxsUnXSwRcg==
Message-ID: <d61ea742-c97c-4f7d-baca-0a568c953846@kernel.org>
Date: Thu, 31 Dec 2026 11:15:40 +0100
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
Subject: Re: [PATCH net 03/11] mptcp: forbid fallback when queuing an MP_JOIN
Content-Language: fr
To: netdev-bot+sashiko@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, cuitao@kylinos.cn, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, stable@vger.kernel.org
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-3-ab56669a26ee@kernel.org>
 <179867515341.2435140.14268781714972869153@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179867515341.2435140.14268781714972869153@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 31/12/2026 00:59, netdev-bot+sashiko@kernel.org wrote:

(...)

>> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
>> index 47860d6ac74d0..ee6710348ab0b 100644
>> --- a/net/mptcp/protocol.c
>> +++ b/net/mptcp/protocol.c
>> @@ -4299,14 +4299,24 @@ bool mptcp_finish_join(struct sock *ssk)
>>  			mptcp_sock_check_graft(parent, ssk);
>>  		}
>>  	} else {
>> -		sock_hold(ssk);
>> -		list_add_tail(&subflow->node, &msk->join_list);
>> -		__set_bit(MPTCP_FLUSH_JOIN_LIST, &msk->cb_flags);
>> +		/* its data can be received before flushing the join list */
>> +		spin_lock_bh(&msk->fallback_lock);
> 
> [Severity: Low]
> This is a pre-existing issue, but should the comment on fallback_lock in
> struct mptcp_sock name allow_subflows instead of allow_join?

Yep, this will be fixed by a patch for net-next.

(...)

> [Severity: Medium]
> Can this new refusal path in mptcp_finish_join() trigger the WARN_ON_ONCE()
> in __mptcp_pm_close_subflow() when it races with mptcp_disconnect()?

(...)

> This is resolved later in the series by "mptcp: pm: tolerate extra_subflows
> reset on disconnect", as mentioned in the notes of this patch. Would it make
> sense to have that patch before this one?

Not needed: this warning has been added in v7.3, and patch 11 fixes the
same commit. All the versions with this warning will then get both
patches.

(...)

> [Severity: High]
> This isn't a bug introduced by this patch, but can the ssk queued here be
> left behind by mptcp_disconnect()?

(...)

> This is resolved at the end of the series by "mptcp: close the subflows from
> the join list", which is mentioned in the notes of this patch for the
> disconnect case.

:-/

Yep, this is fixed by patch 5.

> [Severity: Low]
> This is a pre-existing issue, but is this comment, moved here in
> mptcp_finish_join(), accurate at this point of the series?

No, but it is replaced by patch 7.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

